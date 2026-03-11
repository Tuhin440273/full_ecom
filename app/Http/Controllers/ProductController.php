<?php

namespace App\Http\Controllers;

use App\Models\Brand;
use App\Models\Category;
use App\Models\OtherImage;
use App\Models\Product;
use App\Models\SubCategory;
use App\Models\Unit;
use Illuminate\Http\Request;

class ProductController extends Controller
{
    public function index()
    {
        return view('admin.product.index', ['products' =>  Product::latest()->get(['id', 'name', 'image', 'stock_amount','selling_price', 'sale_count'])]);
    }

    public function create()
    {
        return view('admin.product.create',[
            'categories'        => Category::all(),
            'sub_categories'    => SubCategory::all(),
            'brands'            => Brand::all(),
            'units'             => Unit::all(),
        ]);
    }

    public function getSubCategory()
    {
        $categoryId = $_GET['id'];
        $subCategories = SubCategory::where('category_id', $categoryId)->get();
        return response()->json($subCategories);
    }

    public function store(Request $request)
    {
        $request->validate([
            'category_id'       => 'required',
            'sub_category_id'   => 'required',
            'brand_id'          => 'required',
            'unit_id'           => 'required',
            'name'              => 'required|regex:/^[a-zA-Z-. ]{2,50}$/',
            'image'             => 'required|image',
        ],[
            'category_id.required'  => "Category is required.",
            'name.required'         => "Name is required.",
            'name.regex'            => "Name must be alphabetic.",
        ]);

        $productId = Product::newProduct($request);
        OtherImage::newOtherImage($request->file('other_image'), $productId);
        return back()->with('message', 'Product info saved successfully.');
    }

    public function detail($id)
    {
        return view('admin.product.detail', ['product' => Product::find($id)]);
    }

    public function edit($id)
    {
        return view('admin.product.edit',[
            'categories'        => Category::all(),
            'sub_categories'    => SubCategory::all(),
            'brands'            => Brand::all(),
            'units'             => Unit::all(),
            'product'           => Product::find($id)
        ]);
    }

    public function update(Request $request, $id)
    {
        Product::updateProduct($request, $id);
        if ($images = $request->file('other_image'))
        {
            OtherImage::updateOtherImage($images, $id);
        }
        return redirect('/product')->with('message', 'Product info updated successfully.');
    }

    public function delete($id)
    {
        Product::deleteProduct($id);
        OtherImage::deleteOtherImage($id);
        return back()->with('message', 'Product info deleted successfully.');
    }
}
