<?php

namespace App\Http\Controllers;

use App\Models\Product;
use Cart;
use Illuminate\Http\Request;

class CartController extends Controller
{
    public function addToCart(Request $request, $id)
    {
        $product = Product::find($id);
        Cart::add([
            'id'        => $id,
            'name'      => $product->name,
            'qty'       => $request->qty,
            'price'     => $product->selling_price,
            'weight'    => 550,
            'options'   => [
                'image'     => $product->image,
                'category'  => $product->category->name,
                'brand'     => $product->brand->name,
            ]
        ]);

        return redirect('/show-cart')->with('message', 'Product info saved to cart successfully.');
    }

    public function showCart()
    {
        return view('website.cart.index', [ 'cart_products' => Cart::content() ]);
    }

    public function updateCart(Request $request, $rowId)
    {
        Cart::update($rowId, $request->qty);
        return back()->with('message', 'Updated successfully.');
    }

    public function removeCart($rowId)
    {
        Cart::remove($rowId);
        return back()->with('message', 'Removed successfully.');
    }
}
