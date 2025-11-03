<?php

namespace App\Http\Controllers\API\V1;

use App\Models\Vendor;
use App\Http\Requests\StoreVendorRequest;
use App\Http\Requests\UpdateVendorRequest;
use App\Http\Controllers\Controller;
use App\Http\Requests\BecomeVendorRequest;
use App\Http\Resources\VendorResource;
use App\Http\Responses\CustomResponse;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;

class VendorController extends Controller
{

    //
    public function store(BecomeVendorRequest $request)
    {
        $user = auth('api')->user();

        DB::beginTransaction();

        try {

            // Create Vendor
            $vendor = Vendor::create([
                'user_id'        => $user->id,
                'shop_name'      => $request->shop_name,
                'address'        => $request->address,
                'description'    => $request->description,
                'phone_number'   => $request->phone_number,
                'website_url'    => $request->website_url,
                'business_hours' => $request->business_hours,
                'social_links'   => $request->social_links,
            ]);

            // Attach logo if exists
            if ($request->hasFile('logo')) {
                $vendor->addMediaFromRequest('logo')->toMediaCollection('logo');
            }

            // Update user role & is_vendor flag
            $user->update(['is_vendor' => true]);
            $user->syncRoles(['vendor']);

            DB::commit();

            return CustomResponse::ok(new VendorResource($vendor));
        } catch (\Throwable $e) {
            DB::rollBack();
            report($e);
            return CustomResponse::serverError('Could not create vendor profile.');
        }
    }

    //
    public function show(Vendor $vendor)
    {
        //
        try {
            return CustomResponse::ok(['vendor' => new  VendorResource($vendor)]);
        } catch (\Throwable $e) {
            return CustomResponse::serverError("Something went wrong, Server Error");
        }
    }


    public function update(UpdateVendorRequest $request)
    {
        $vendor = auth('api')->user()->vendor;

        DB::beginTransaction();
        try {
            $vendor->update($request->validated());
            
            if ($request->hasFile('logo')) {
                $vendor->clearMediaCollection('logo');
                $vendor->addMediaFromRequest('logo')->toMediaCollection('logo');
            }

            DB::commit();
            return CustomResponse::ok(new VendorResource($vendor));
        } catch (\Throwable $e) {
            DB::rollBack();
            report($e);
            return CustomResponse::serverError('Could not update vendor.');
        }
    }

    //
    public function destroy(Vendor $vendor)
    {
        //
    }

    ///===========================================================
    ///                     Vendor tags
    ///===========================================================
    //
    public function getTags()
    {
        $vendor = auth('api')->user()->vendor;
        return CustomResponse::ok($vendor->tags);
    }

    public function addTags(Request $request)
    {
        $request->validate([
            'tag_ids' => ['required', 'array'],
            'tag_ids.*' => ['integer', 'exists:tags,id'],
        ]);

        $vendor = auth('api')->user()->vendor;
        $vendor->tags()->attach($request->tag_ids);

        return CustomResponse::ok($vendor->tags()->get(['name' , 'id' , 'slug']));
    }

    public function updateTags(Request $request)
    {
        $request->validate([
            'tag_ids' => ['required', 'array'],
            'tag_ids.*' => ['integer', 'exists:tags,id'],
        ]);

        $vendor = auth('api')->user()->vendor;
        $vendor->tags()->sync($request->tag_ids);

        return CustomResponse::ok($vendor->tags()->get(['name' , 'id' , 'slug']));
    }

    public function removeTags(Request $request)
    {
        $request->validate([
            'tag_ids' => ['required', 'array'],
            'tag_ids.*' => ['integer', 'exists:tags,id'],
        ]);

        $vendor = auth('api')->user()->vendor;
        $vendor->tags()->detach($request->tag_ids);

        return CustomResponse::ok($vendor->tags()->get());
    }
}
