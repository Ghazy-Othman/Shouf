<?php

namespace Database\Seeders;

use Illuminate\Database\Console\Seeds\WithoutModelEvents;
use Illuminate\Database\Seeder;
use Spatie\Permission\Models\Role;

class RoleSeeder extends Seeder
{
    /**
     * Run the database seeds.
     */
    public function run(): void
    {
        //
        app()[\Spatie\Permission\PermissionRegistrar::class]->forgetCachedPermissions();

        $admin_role = Role::firstOrCreate(['name' => 'admin', 'guard_name' => 'api']);
        $user_role = Role::firstOrCreate(['name' => 'user', 'guard_name' => 'api']);
        $vendor_role = Role::firstOrCreate(['name' => 'vendor', 'guard_name' => 'api']);
    }
}
