<?php

namespace App\Http\Controllers;

use Illuminate\Http\Request;
use App\Models\Order;
use App\Models\User;
use App\Models\Product;
use App\Models\Brand;
use App\Models\Category;

class DashboardController extends Controller
{
    public function index()
{
    // Total Orders and Pending Orders Count
    $totalOrders = Order::count();
    $pendingOrdersCount = Order::where('order_status', 'Pending')->count();

    // Total Revenue
    $totalRevenue = Order::sum('order_total');

    // Total Users
    $totalUsers = User::count(); 

    // Recent Users
    $recentOrders = Order::latest()->take(5)->get();

    // Total Categories
    $totalCategories = Category::count();

    return view('admin.dashboard.index', compact(
        'totalOrders', 
        'totalRevenue', 
        'totalUsers', 
        'recentOrders',
        'totalCategories',
        'pendingOrdersCount'
    ));
}
}