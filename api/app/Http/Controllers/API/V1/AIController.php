<?php

namespace App\Http\Controllers\API\V1;

use App\Http\Controllers\Controller;
use App\Http\Responses\CustomResponse;
use App\Models\Tag;
use Gemini\Laravel\Facades\Gemini;
use Illuminate\Http\Request;
use Throwable;
use Illuminate\Support\Facades\Http;
use Illuminate\Support\Str;
use Illuminate\Support\Facades\DB;

class AIController extends Controller
{
    //
    public function improve(Request $request)
    {
        $data = $request->validate([
            'ad_text'  => 'required|string|max:2000',
            'platform' => 'nullable|string|max:100',
            'audience' => 'nullable|string|max:100',
        ]);

        $adText  = trim($data['ad_text']);
        $platform = $data['platform'] ?? 'Generic';
        $audience = $data['audience'] ?? '';


        $prompt = <<<PROMPT
    You are a professional ad copywriter, editor and grammar corrector. Turn the user's English ad text into a polished, honest, platform-ready JSON object. **Return only valid JSON** and nothing else.

    INPUT:
    - original: the user's ad text (below)
    - platform: {$platform}
    - audience: {$audience}

    RULES (follow exactly):
    1. Correct all grammar, spelling, punctuation and awkward phrasing. Do NOT invent facts (prices, specs, dates). If a fact is missing, use neutral placeholders like "see photos for condition" or "specs available on request".
    2. Produce benefit-focused copy, not generic fluff.
    3. Provide three tone variants: "friendly", "professional", "urgent".
    4. Provide lengths:
    - headline (≤70 chars)
    - short (≤150 chars)
    - medium (150–300 chars)
    - long (up to ~700 chars)
    5. Provide 4–6 bullet points (each 6–12 words).
    6. Provide one CTA appropriate for the platform.
    7. Provide up to 8 tags/hashtags (lowercase, no commas).
    8. Output strict JSON with these exact keys:
    {
    "original": "...",
    "corrected": "...",
    "headline": "...",
    "variants": {
        "friendly": {
        "short": "...",
        "medium": "...",
        "long": "...",
        "bullets": ["...", "..."],
        "cta": "...",
        "tags": ["tag1","tag2"]
        },
        "professional": { ... },
        "urgent": { ... }
    },
    "notes": "" // if placeholders were used, describe them; otherwise empty string
    }

    Now produce the JSON for the following ad text (insert original exactly as provided):
    \"\"\"{$adText}\"\"\"
    PROMPT;

        try {
            //
            $response = Gemini::generativeModel('gemini-1.5-flash')
                ->generateContent($prompt);

            //
            $text = method_exists($response, 'text') ? $response->text() : (string) $response;

            //
            $json = json_decode($text, true);

            //
            if ($json === null) {
                // 
                if (preg_match('/\{.*\}/s', $text, $matches)) {

                    $candidate = $matches[0];
                    $candidate = str_replace(["\xC2\xA0", "\r\n"], [' ', "\n"], $candidate);
                    $json = json_decode($candidate, true);
                    if ($json === null) {
                        $candidateFixed = preg_replace('/,(\s*[\]}])/m', '$1', $candidate);
                        $json = json_decode($candidateFixed, true);
                    }
                }
            }

            if ($json === null) {

                return response()->json([
                    'success' => false,
                    'message' => 'Model did not return valid JSON. See raw output below.',
                    'raw_output' => $text,
                ], 502);
            }


            return response()->json([
                'success' => true,
                'data' => $json,
            ]);
        } catch (Throwable $e) {
            return response()->json([
                'success' => false,
                'message' => 'Request to Gemini failed.',
                'error' => $e->getMessage(),
            ], 500);
        }
    }

    //
    public function suggestNewTag(Request $request)
    {
        $data = $request->validate([
            'new_tag' => 'required|string|max:100',
        ]);

        $newTagRaw = trim($data['new_tag']);

        //
        $existingTags = Tag::query()->pluck('name')->map(function ($t) {
            return (string) $t;
        })->toArray();

        //
        $existingTagsJson = json_encode(array_values($existingTags), JSON_UNESCAPED_UNICODE);


        $prompt = "You are a tag deduplication assistant. Given a list of existing tags (exactly as provided) and a candidate new tag, decide whether the candidate should be added or rejected because an existing tag is semantically the same or too close.\n\n"
            . "Rules (follow exactly):\n"
            . "1. Consider synonyms, plurals, close spellings, abbreviations, and singular/plural forms.\n"
            . "2. If any existing tag is the same or semantically equivalent to the new tag, return that as the matched_tag and set \"add\": false.\n"
            . "3. If none are close, set \"add\": true.\n"
            . "4. DO NOT invent any new tags. Use provided tags only.\n"
            . "5. Return only valid JSON and nothing else.\n\n"
            . "Input:\n"
            . "- existing_tags: " . $existingTagsJson . "\n"
            . "- new_tag: \"" . addslashes($newTagRaw) . "\"\n\n"
            . "Output JSON exactly with these keys:\n"
            . "{\n"
            . "  \"add\": boolean,\n"
            . "  \"matched_tag\": string|null,\n"
            . "  \"reason\": string\n"
            . "}\n\n"
            . "Now analyze and return only the JSON.";

        try {
            $response = Gemini::generativeModel('gemini-1.5-flash')->generateContent($prompt);


            $text = method_exists($response, 'text') ? $response->text() : (string) $response;


            $json = json_decode($text, true);


            if ($json === null && preg_match('/\{.*\}/s', $text, $matches)) {
                $candidate = $matches[0];

                $candidate = str_replace(["\xC2\xA0", "\r\n"], [' ', "\n"], $candidate);
                $json = json_decode($candidate, true);
                if ($json === null) {

                    $candidateFixed = preg_replace('/,(\s*[\]}])/m', '$1', $candidate);
                    $json = json_decode($candidateFixed, true);
                }
            }

            if ($json === null || !array_key_exists('add', $json)) {

                return response()->json([
                    'success' => false,
                    'error' => 'Model did not return valid JSON with expected "add" key.',
                    'raw_output' => $text,
                ], 502);
            }

            $add = (bool) $json['add'];
            $matched = isset($json['matched_tag']) && $json['matched_tag'] !== '' ? $json['matched_tag'] : null;
            $reason = isset($json['reason']) ? $json['reason'] : '';

            return response()->json([
                'success' => $add,
                'matched_tag' => $matched,
                'reason' => $reason,
                'source' => 'ai',
            ]);
        } catch (Throwable $e) {
            return response()->json([
                'success' => false,
                'error' => 'Request to Gemini failed: ' . $e->getMessage(),
            ], 500);
        }
    }

    /**
     * Ask external tag-suggester API if a new tag is safe to add.
     * - Calls FastAPI /check-tag
     * - If response->add === true => create tag (unique slug)
     * - Returns message and matched_tags (as returned from FastAPI)
     */
    public function checkTag(Request $request)
    {
        $data = $request->validate([
            'new_tag'   => 'required|string|max:255',
            'threshold' => 'nullable|numeric|min:0|max:1',
        ]);

        $newTag = trim($data['new_tag']);
        $threshold = isset($data['threshold']) ? (float) $data['threshold'] : null;

        // Get existing tags from DB (authoritative)
        $existingTags = Tag::query()->pluck('name')->map(fn($t) => (string)$t)->toArray();

        $payload = [
            'existing_tags' => $existingTags,
            'new_tag'       => $newTag,
        ];

        if ($threshold !== null) {
            $payload['threshold'] = $threshold;
        }

        // External service URL from config/services.php (or .env)
        $apiUrl = config('services.tag_suggester.url', env('TAG_SUGGESTER_URL', 'http://127.0.0.1:8000/check-tag'));

        try {
            // call the FastAPI server (10s timeout)
            $response = Http::timeout(10)->post($apiUrl, $payload);
        } catch (Throwable $e) {
            report($e);
            return CustomResponse::serverError('Tag suggestion service unreachable or timed out.');
        }

        if (! $response->successful()) {
            // return service error body if helpful
            $body = $response->body();
            return CustomResponse::serverError("Tag suggestion service error: {$body}");
        }

        $json = $response->json();

        $add = isset($json['add']) ? (bool)$json['add'] : false;
        $matched = $json['matched_tags'] ?? [];

        // If API says the tag can be added, persist it (avoid duplicates)
        if ($add) {
            // Avoid exact-name duplicates (case-insensitive)
            $exists = Tag::whereRaw('LOWER(name) = ?', [Str::lower($newTag)])->exists();

            if ($exists) {
                return CustomResponse::ok([
                    'message' => "Tag '{$newTag}' already exists in database.",
                    'matched_tags' => $matched,
                ]);
            }

            DB::beginTransaction();
            try {
                $tag = Tag::create([
                    'name' => $newTag,
                ]);

                DB::commit();

                return CustomResponse::ok([
                    'message' => "Tag '{$newTag}' added successfully.",
                    'matched_tags' => $matched,
                    'tag' => $tag, // optional: created tag object
                ]);
            } catch (Throwable $e) {
                DB::rollBack();
                report($e);
                return CustomResponse::serverError('Failed to save new tag.');
            }
        }

        // Not allowed to add: return matched tags to help the client decide
        return CustomResponse::ok([
            'message' => "Tag '{$newTag}' is similar to existing tags and was not added.",
            'matched_tags' => $matched,
        ]);
    }
}
