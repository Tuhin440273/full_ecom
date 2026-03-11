<?php

namespace App\Http\Controllers;

use App\Models\Category;
use App\Models\Product;
use Illuminate\Http\Request;

class WebsiteController extends Controller
{
    public function index()
    {
        $products           = Product::where('status', 1)->latest()->get();
        $featuredProducts   = Product::where(['status' => 1, 'featured_status' => 1])->latest()->skip(3)->take(3)->get();
        $homeCategories     = Category::where(['status' => 1, 'home_status' => 1])->take(3)->get();
        $categories         = Category::where('status', 1)->with(['products' => function($q) {
            $q->where('status', 1)->latest()->take(6);
        }])->withCount('products')->get();

        return view('website.home.index', [
            'products'          => $products,
            'featured_products' => $featuredProducts,
            'home_categories'   => $homeCategories,
            'categories'        => $categories,
        ]);
    }

    public function category($id)
    {
        $products = Product::where(['status' => 1, 'category_id' => $id])->latest()->get();
        return view('website.category.index', ['products' => $products]);
    }

    public function product($id)
    {
        return view('website.product.index', ['product' => Product::find($id)]);
    }

    public function allProduct()
    {
        return view('website.product.all', ['products' => Product::where('status', 1)->latest()->get()]);
    }

    public function viewCart()
    {
        return view('website.cart.view-cart');
    }

    public function login()
    {
        return view('website.auth.index');
    }

    public function blog()
    {
        return view('website.blog.index');
    }

    public function about()
    {
        return view('website.about.index');
    }

    public function contact()
    {
        return view('website.contact.index');
    }

    public function returnPolicy()
    {
        return view('website.return_policy.index');
    }
}
