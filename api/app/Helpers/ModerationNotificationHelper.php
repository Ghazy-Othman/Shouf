<?php

namespace App\Helpers;

use App\Models\Ad;
use Illuminate\Support\Arr;
use Illuminate\Support\Facades\Log;

class ModerationNotificationHelper
{
    /**
     * Build notification payload from moderation responses.
     *
     * @param  Ad  $ad
     * @param  array  $responses  // array keyed by media id or single response
     * @return array
     *
     * Returned array:
     * [
     *   'status' => 'Accepted'|'Rejected',
     *   'message' => 'string',
     *   'reasons' => ['string', ...],
     *   'content' => json_string_of_responses
     * ]
     */
    public static function buildNotificationPayload(Ad $ad, array $responses): array
    {
        // Normalize single-response (not keyed by media id)
        $normalized = self::normalizeResponses($responses);

        $overallRejected = false;
        $reasons = [];
        $details = [];

        foreach ($normalized as $mediaId => $resp) {
            if (!is_array($resp)) {
                continue;
            }

            // Use final_decision when provided by provider
            $finalDecision = Arr::get($resp, 'final_decision');

            // If provider gave an explicit decision
            if ($finalDecision !== null) {
                $isRejected = !in_array(strtoupper($finalDecision), ['OK', 'ACCEPT', 'ALLOW'], true);
            } else {
                // Fallback: any moderation subcall with *_content = true => rejected
                $isRejected = self::responseHasFlaggedContent($resp);
            }

            if ($isRejected) {
                $overallRejected = true;
            }

            // Collect reasons (either provider's reject_criteria or examine subcalls)
            $criteria = Arr::get($resp, 'reject_criteria', []);
            if (is_string($criteria)) {
                $criteria = [$criteria];
            }

            if (!empty($criteria)) {
                foreach ($criteria as $crit) {
                    $friendly = self::mapCriterionToFriendlyReason($crit, $resp);
                    if ($friendly) {
                        $reasons[] = $friendly;
                        $details[$crit][] = $friendly;
                    }
                }
            } else {
                // No explicit reject_criteria -> examine subcalls for flagged results
                $subcalls = Arr::get($resp, 'sub_calls', []);
                foreach ($subcalls as $call) {
                    $sub = Arr::get($resp, $call);
                    if (is_array($sub)) {
                        $flagKey = self::detectFlagKeyInSubcall($sub);
                        if ($flagKey !== null && Arr::get($sub, $flagKey) === true) {
                            $friendly = self::mapCriterionToFriendlyReason($call, $resp);
                            $reasons[] = $friendly;
                            $details[$call][] = $friendly;
                            $overallRejected = true;
                        }
                    }
                }
            }

            // Also capture media id or filename for message clarity
            $mediaInfo = Arr::get($resp, 'media.file_image') ?? Arr::get($resp, 'media.file');
            if ($mediaInfo) {
                $details['media'][] = $mediaInfo;
            } else {
                $details['media'][] = $mediaId;
            }
        }

        // Remove duplicates and empty reasons
        $reasons = array_values(array_unique(array_filter($reasons)));

        // Build message
        if ($overallRejected) {
            $reasonsString = $reasons ? implode('; ', $reasons) : 'unspecified moderation rules';
            $message = "Your ad has been rejected because of: {$reasonsString}. Please remove or replace the offending images and resubmit. If you believe this is an error, contact support.";
            $status = 'Rejected';
        } else {
            $message = "Your ad has been published.";
            $status = 'Accepted';
        }

        return [
            'status'  => $status,
            'message' => $message,
            'content' => json_encode($normalized),
            'reasons' => $reasons,
            'details' => $details,
        ];
    }

    /**
     * Normalize responses: if input is a single response, make it an array keyed by 0.
     */
    protected static function normalizeResponses(array $responses): array
    {
        // If associative with numeric-like keys or media ids already, leave as-is.
        // If seems like a single response (has sub_calls or final_decision), wrap it.
        if (empty($responses)) {
            return [];
        }

        // if first item has 'final_decision' or 'sub_calls' treat as single response
        $first = reset($responses);
        if (is_array($first) && (array_key_exists('final_decision', $first) || array_key_exists('sub_calls', $first))) {
            // Check if original array was numeric => maybe already list; ensure keyed by media id if not
            $isList = array_values($responses) === $responses; // numeric indexed
            if ($isList) {
                // assign numeric keys
                return $responses;
            }
            // otherwise maybe it's a single associative response keyed by something else -> return as is
        }

        // If the array keys are not descriptive, return as-is; else assume caller passed keyed responses already
        return $responses;
    }

    /**
     * Check if any subcall has flagged content (detect keys like 'porn_content', 'gore_content', etc).
     */
    protected static function responseHasFlaggedContent(array $resp): bool
    {
        foreach ($resp as $key => $value) {
            if (!is_array($value)) {
                continue;
            }
            // Common flag keys end with '_content' or named 'nb_face' etc
            foreach ($value as $k => $v) {
                if (is_string($k) && str_ends_with($k, '_content') && $v === true) {
                    return true;
                }
            }
        }
        return false;
    }

    /**
     * Map provider criterion name to a readable sentence + confidence when possible.
     */
    protected static function mapCriterionToFriendlyReason(string $criterion, array $resp): ?string
    {
        $map = [
            'porn_moderation' => 'Pornographic content',
            'gore_moderation' => 'Graphic violence / gore',
            'drug_moderation' => 'Drug related content',
            'hate_sign_moderation' => 'Hate sign / symbol',
            'money_moderation' => 'Sensitive money/bank info',
            'weapon_moderation' => 'Weapon related content',
            'obscene_gesture_moderation' => 'Obscene gesture',
            'suggestive_nudity_moderation' => 'Suggestive nudity',
            'qr_code_moderation' => 'QR code detected',
            'face_detection' => 'Face detection issue',
            'gender_detection' => 'Gender detection (sensitive)',
            'age_detection' => 'Age detection (sensitive)',
        ];

        $friendly = $map[$criterion] ?? ucfirst(str_replace('_', ' ', $criterion));

        // try to append confidence score if present in that subcall
        $sub = Arr::get($resp, $criterion, []);
        if (is_array($sub)) {
            $confKeys = ['confidence_score', 'confidence_score_decision', 'confidence_score_final', 'confidence'];
            foreach ($confKeys as $ck) {
                if (isset($sub[$ck])) {
                    $friendly .= ' (confidence: ' . round($sub[$ck], 3) . ')';
                    return $friendly;
                }
                // some subcall nested keys e.g. porn_moderation -> confidence_score
                if (isset($sub['confidence_score'])) {
                    $friendly .= ' (confidence: ' . round($sub['confidence_score'], 3) . ')';
                    return $friendly;
                }
                // Or boolean flag+confidence pattern
                foreach ($sub as $k2 => $v2) {
                    if (is_string($k2) && str_ends_with($k2, '_content') && isset($sub['confidence_score'])) {
                        $friendly .= ' (confidence: ' . round($sub['confidence_score'], 3) . ')';
                        return $friendly;
                    }
                }
            }
        }

        // If not, try top-level confidence
        if (isset($resp['confidence_score_decision'])) {
            $friendly .= ' (confidence: ' . round($resp['confidence_score_decision'], 3) . ')';
        }

        return $friendly;
    }

    /**
     * Attempt to detect a boolean flag key inside a moderation subcall array.
     * Returns the flag key name (e.g. 'porn_content') or null.
     */
    protected static function detectFlagKeyInSubcall(array $sub): ?string
    {
        foreach ($sub as $k => $v) {
            if (is_string($k) && str_ends_with($k, '_content') && is_bool($v)) {
                return $k;
            }
        }
        return null;
    }
    public static function buildCombinedPayload($ad, ?array $imageResponses = null, ?array $textResponse = null): array
    {
        $imageResponses = $imageResponses ?? [];
        $textResponse = $textResponse ?? null;

        // Build image analysis payload (reuse existing function)
        $imagePayload = self::buildNotificationPayload($ad, $imageResponses);

        // If images were rejected, return immediately
        if ($imagePayload['status'] === 'Rejected') {
            return $imagePayload;
        }

        //
        $textRejected = $textResponse['rejected'];
        $textReasons = $textResponse['reasons'];

        // ---- COMPOSE RESULT ----
        if ($textRejected) {
            $message = "Your ad has been rejected due to text moderation issues: "
                . implode('; ', $textReasons)
                . ". Please edit your ad text and resubmit.";
            $status = 'Rejected';
            $reasons = array_merge($imagePayload['reasons'], $textReasons);
        } else {
            $message = "Your ad has been published. ✅ (Images passed, Text passed)";
            $status = 'Accepted';
            $reasons = $imagePayload['reasons'];
        }

        // ---- CONTENT for debugging ----
        $content = [
            'images' => $imageResponses,
            'text'   => $textResponse,
        ];

        return [
            'status'  => $status,
            'message' => $message,
            'reasons' => $reasons,
            'content' => json_encode($content),
            'details' => [
                'image_details' => $imagePayload['details'] ?? [],
                'text_details'  => $textResponse,
            ],
        ];
    }


    /**
     * Extract human friendly reasons from Sightengine text response.
     *
     * @param array $resp
     * @return array
     */
    protected static function extractTextReasonsFromSightResponse(array $resp): array
    {
        $reasons = [];
        $threshold = (float)config('services.sightengine.threshold', 0.7);

        // Generic scanning: look for keys that contain a numeric probability or 'match' boolean
        array_walk_recursive($resp, function ($value, $key) use (&$reasons, $threshold) {
            // If the key looks like a probability or score and is numeric and above threshold
            if (in_array($key, ['probability', 'prob', 'score', 'confidence'], true) && is_numeric($value) && $value >= $threshold) {
                // Determine parent path identifier via debug (we cannot access parent key via array_walk_recursive)
                // We'll append a generic reason; more advanced mapping can parse the response shape if needed
                $reasons[] = "Text flagged (score: " . round($value, 3) . ")";
            }

            // keys like 'match' true
            if (($key === 'match' || $key === 'flag' || $key === 'match_found') && $value === true) {
                $reasons[] = "Text matched a disallowed pattern";
            }
        });

        // De-dupe and return
        $reasons = array_values(array_unique($reasons));
        return $reasons;
    }
}
