<?php

namespace App\Http\Controllers;

use App\Models\User;
use Illuminate\Http\Request;

class UserController extends Controller
{
    public function index()
    {
        return view('admin.user.index', ['users' => User::latest()->get()]);
    }

    public function create()
    {
        return view('admin.user.create');
    }

    public function store(Request $request)
    {
        $user = new User();
        $user->name         = $request->name;
        $user->email        = $request->email;
        $user->password     = bcrypt($request->password);
        $user->role         = $request->role;
        $user->save();
        return back()->with('message', 'User info created successfully.');
    }

    public function update(Request $request, $id)
    {
        $user = User::find($id);
        $user->name         = $request->name;
        $user->email        = $request->email;
        if (isset($request->password))
        {
            $user->password     = bcrypt($request->password);
        }

        $user->role         = $request->role;
        $user->save();
        return back()->with('message', 'User info updated successfully.');
    }
}
