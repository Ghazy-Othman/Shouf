<?php

namespace App\Http\Controllers\API\V1;

use App\Models\Ad;
use App\Http\Requests\StoreAdRequest;
use App\Http\Requests\UpdateAdRequest;
use App\Http\Controllers\Controller;
use App\Http\Resources\AdResource;
use App\Http\Responses\CustomResponse;
use App\Jobs\ModerateAdImages;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Log;

class AdController extends Controller
{
    //
    public function index(Request $request)
    {
        $query = Ad::with(['tags', 'vendor.user'])
            ->when($request->filled('tags'), function ($q) use ($request) {
                $q->whereHas('tags', function ($tq) use ($request) {
                    $tq->whereIn('tags.id', (array)$request->tags);
                });
            })
            ->when($request->filled('sort'), function ($q) use ($request) {
                $sort = $request->sort === 'views' ? 'views_count' : 'created_at';
                $q->orderBy($sort, 'desc');
            }, function ($q) {
                $q->orderBy('created_at', 'desc');
            });

        $ads = $query->paginate($request->get('per_page', 10));
        return CustomResponse::ok(AdResource::collection($ads));
    }

    //
    public function store(StoreAdRequest $request)
    {
        DB::beginTransaction();
        try {
            $vendor = auth('api')->user()->vendor;
            $ad = $vendor->ads()->create([
                'title'   => $request->title,
                'content' => $request->content,
                'status'  => 'pending',
            ]);


            if ($request->has('tag_ids')) {
                $ad->tags()->sync($request->tag_ids);
            }

            if ($request->hasFile('images')) {
                foreach ($request->file('images') as $image) {
                    $ad->addMedia($image)->toMediaCollection('images');
                }
            }
            DB::commit();
            Log::info("Ad has been created successfull ✅");

            Log::info("Queued moderate job ⚒️");
            // Dispatch moderation job
            ModerateAdImages::dispatch($ad);

            Log::info("Send response to user 🔁");
            return CustomResponse::ok([new AdResource($ad)]);
        } catch (\Throwable $e) {
            DB::rollBack();
            report($e);
            return CustomResponse::serverError('Could not create Ad.');
        }
    }

    //
    public function show(Ad $ad)
    {
        $ad->views_count++;
        $ad->save();
        return CustomResponse::ok(new AdResource($ad->load(['tags', 'vendor.user'])));
    }

    //
    public function update(UpdateAdRequest $request, Ad $ad)
    {
        DB::beginTransaction();
        try {
            $ad->update([
                'title' => $request->title,
                'content' => $request->content,
            ]);

            if ($request->has('tag_ids')) {
                $ad->tags()->sync($request->tag_ids);
            }

            if ($request->hasFile('images')) {
                $ad->clearMediaCollection('images');
                foreach ($request->file('images') as $image) {
                    $ad->addMedia($image)->toMediaCollection('images');
                }
            }

            DB::commit();
            return CustomResponse::ok(new AdResource($ad));
        } catch (\Throwable $e) {
            DB::rollBack();
            report($e);
            return CustomResponse::serverError('Could not update Ad.');
        }
    }

    //
    public function destroy(Ad $ad)
    {
        try {
            $ad->tags()->detach();
            $ad->clearMediaCollection('images');
            $ad->delete();

            return CustomResponse::noContent();
        } catch (\Throwable $e) {
            report($e);
            return CustomResponse::serverError('Could not delete Ad.');
        }
    }
}
