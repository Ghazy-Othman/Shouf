<?php

namespace App\Jobs;

use App\Models\Ad;
use App\Services\SightengineTextModerationService;
use App\Helpers\ModerationNotificationHelper;
use App\Models\AdNotification;
use App\Services\TextModerationService;
use Illuminate\Bus\Queueable;
use Illuminate\Contracts\Queue\ShouldQueue;
use Illuminate\Foundation\Bus\Dispatchable;
use Illuminate\Queue\SerializesModels;
use Illuminate\Support\Facades\Log;

class ModerateAdText implements ShouldQueue
{
    use Dispatchable, Queueable, SerializesModels;

    protected Ad $ad;
    protected array $imageResponses;

    public function __construct(Ad $ad, array $imageResponses = [])
    {
        $this->ad = $ad;
        $this->imageResponses = $imageResponses;
    }

    public function handle(TextModerationService $textService)
    {
        try {
            Log::info("Start Text Moderation... ⏳");

            // Compose text to check - title + content
            $text = trim(($this->ad->title ?? '') . "\n\n" . ($this->ad->content ?? ''));

            $textResp = $textService->moderateText($text);

            Log::info("Finish Text Moderation...🔁");

            //
            $threshold = (float) config('services.sightengine.threshold', 0.6); // default 0.60

            //
            $textResult = [
                'raw' => $textResp,
                'rejected' => false,
                'reasons' => [],
            ];

            // Log::info("threshold " . $threshold) ;
            if (is_array($textResp) && isset($textResp['moderation_classes']) && is_array($textResp['moderation_classes'])) {
                // 'available' key contains list of classes — skip that element
                foreach ($textResp['moderation_classes'] as $class => $score) {
                    if ($class === 'available') {
                        continue;
                    }

                    // Log::info("Check class ") ;
                    // ensure numeric & compare
                    $scoreFloat = is_numeric($score) ? (float) $score : null;
                    // Log::info("Check score " . $score) ;
                    // Log::info("Check score " . $scoreFloat) ;
                    if ($scoreFloat !== null && $scoreFloat >= $threshold) {
                        // Log::info("Failed class ".$class) ;
                        $textResult['rejected'] = true;
                        $textResult['reasons'][] = self::mapTextClassToReason($class, $scoreFloat);
                    }
                }
            } else {
                // If the response is null or in unexpected format, treat as allowed but log it for debugging.
                Log::warning('Sightengine text response unexpected.', ['ad_id' => $this->ad->id, 'response' => $textResp]);
            }

            Log::info("Build combined payload...🔁");

            // Pass the normalized textResult (includes raw response and computed reasons) to the helper
            $payload = ModerationNotificationHelper::buildCombinedPayload($this->ad, $this->imageResponses, $textResult);

            Log::info("Notify User...🔔");

            // Persist notification
            AdNotification::create([
                'user_id' => $this->ad->vendor->user_id,
                'ad_id'   => $this->ad->id,
                'content' => $payload['content'],
                'status'  => $payload['status'],
                'message' => $payload['message'],
            ]);

            // Update Ad status accordingly
            if ($payload['status'] === 'Accepted') {
                $this->ad->update(['status' => 'published']);
            } else {
                $this->ad->update(['status' => 'rejected']);
            }

            Log::info("Moderation job finished for ad", ['ad_id' => $this->ad->id, 'final_status' => $payload['status']]);
        } catch (\Throwable $e) {
            Log::error("Error in ModerateAdText job: " . $e->getMessage(), ['ad_id' => $this->ad->id]);
            // Optionally rethrow to let the job be retried:
            throw $e;
        }
    }

    /**
     * Map sightengine moderation class to readable reason text
     *
     * @param string $class
     * @param float $score
     * @return string
     */
    protected static function mapTextClassToReason(string $class, float $score): string
    {
        $map = [
            'sexual' => 'Sexual content',
            'discriminatory' => 'Discriminatory language',
            'insulting' => 'Insulting language',
            'violent' => 'Violent content',
            'toxic' => 'Toxic language',
            'self-harm' => 'Self-harm content',
        ];

        $friendly = $map[$class] ?? ucfirst(str_replace('_', ' ', $class));
        return "{$friendly} (score: " . round($score, 3) . ")";
    }
}
