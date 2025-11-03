<?php

namespace App\Http\Requests;

use Illuminate\Foundation\Http\FormRequest;

class UpdateVendorRequest extends FormRequest
{
    /**
     * Determine if the user is authorized to make this request.
     */
    public function authorize(): bool
    {
        return true;
    }

    /**
     * Get the validation rules that apply to the request.
     *
     * @return array<string, \Illuminate\Contracts\Validation\ValidationRule|array<mixed>|string>
     */
    public function rules(): array
    {
        return [
            'shop_name'      => ['sometimes', 'string', 'max:255'],
            'address'        => ['nullable', 'string', 'max:255'],
            'description'    => ['nullable', 'string'],
            'phone_number'   => ['nullable', 'string', 'max:20'],
            'website_url'    => ['nullable', 'url'],
            'social_links'   => ['nullable', 'array'],
            'social_links.*' => ['nullable', 'url'],
            'logo'           => ['nullable', 'image', 'max:2048'],
            // 'business_hours' => ['nullable', 'array'],
            // 'business_hours.*.day'  => ['required_with:business_hours', 'string'],
            // 'business_hours.*.open' => ['required_with:business_hours', 'string'],
            // 'business_hours.*.close' => ['required_with:business_hours', 'string'],
        ];
    }
}
