<?php

namespace App\Http\Controllers\API\V1;

use App\Http\Controllers\Controller;
use App\Http\Requests\Auth\ForgetPasswordRequest;
use App\Http\Requests\Auth\LoginRequest;
use App\Http\Requests\Auth\RegisterRequest;
use App\Http\Requests\Auth\ResetPasswordRequest;
use App\Http\Resources\UserResource;
use App\Http\Responses\CustomResponse;
use App\Models\User;
use App\Notifications\RequestCodeNotification;
use Exception;
use Ichtrojan\Otp\Otp;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Hash;
use Illuminate\Support\Facades\Log;
use Tymon\JWTAuth\Facades\JWTAuth;

class AuthController extends Controller
{
    //
    public function register(RegisterRequest $register_request)
    {
        try {

            $data = $register_request->validated();

            //
            $user = User::create([
                'name' => $data['name'],
                'email' => $data['email'],
                'password' => Hash::make($data['password']),
            ]);

            $user->assignRole($data['role']);
            $token = JWTAuth::fromUser($user);;

            $response = [
                'token' => $token,
                'user' => new UserResource($user),
            ];

            /// Add events if needed

            return CustomResponse::created($response);
        } catch (Exception $exception) {
            Log::error($exception->getMessage());
        }
        return CustomResponse::serverError("Check logs for more info");
    }
    //
    public function login(LoginRequest $login_request)
    {
        try {

            $data = $login_request->validated();

            if (!$token = auth('api')->attempt($data)) {
                return CustomResponse::unauthorized("Wrong email or password !!!");
            }
            $resposne = [
                'token' => $token,
            ];

            /// Add events if needed

            return CustomResponse::ok($resposne);
        } catch (Exception $exception) {
            Log::error($exception->getMessage());
        }

        return CustomResponse::serverError("Check logs for more info");
    }
    //
    public function forgetPassword(ForgetPasswordRequest $forget_password_request)
    {
        try {
            $data = $forget_password_request->validated();

            $user = User::where('email', $data['email'])->first();

            ///TODO 
            // $user->notify(new RequestCodeNotification());

            $code = (new Otp)->generate($user->email, 'alpha_numeric', 7, 5);

            /// Add events if needed
            return CustomResponse::ok(['data' => $code->token]);
        } catch (Exception $exception) {
            Log::error($exception->getMessage());
            return CustomResponse::serverError("Check logs for more info");
        }
    }
    //
    public function resetPassword(ResetPasswordRequest $reset_password_request)
    {
        try {
            $data = $reset_password_request->validated();

            $validate_code = (new Otp)->validate($data['email'], $data['code']);

            if ($validate_code->status) {
                $user = User::where('email', $data['email'])->first();
                $user->password = Hash::make($data['password']);
                $user->save();

                /// Add events if needed
                return CustomResponse::noContent();
            } else {
                return CustomResponse::badRequest($validate_code->message);
            }
        } catch (Exception $exception) {
            Log::error($exception->getMessage());
            return CustomResponse::serverError("Check logs for more info");
        }
    }
    //
    public function logout()
    {
        try {
            auth('api')->logout();
            /// Add events if needed
            return CustomResponse::noContent();
        } catch (Exception $exception) {
            Log::error($exception->getMessage());
        }
        return CustomResponse::serverError("Check logs for more info");
    }
}
