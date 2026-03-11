<?php

namespace App\Http\Controllers;

use App\Models\Customer;
use App\Models\Order;
use Illuminate\Http\Request;
use Session;

class CustomerAuthController extends Controller
{
    public function loginCheck(Request $request)
    {
        $customer = Customer::where('email', $request->email)->first();
        if ($customer)
        {
            if ( password_verify($request->password, $customer->password) )
            {
                Session::put('customer_id', $customer->id);
                Session::put('customer_name', $customer->name);

                return redirect('/customer/dashboard');
            }
            else
            {
                return back()->with('message', 'Password is invalid.');
            }
        }
        else
        {
            return back()->with('message', 'Email is invalid.');
        }

    }

    public function dashboard()
    {
        $orders = Order::where('customer_id', Session::get('customer_id'))->latest()->get();
        return view('customer.dashboard', compact('orders'));
    }

    public function profile()
    {
        return view('customer.profile');
    }

    public function order()
    {
        return view('customer.order');
    }

    public function changePassword()
    {
        return view('customer.change-password');
    }

    public function logout()
    {
        Session::forget('customer_id');
        Session::forget('customer_name');

        return redirect('/');
    }
}
