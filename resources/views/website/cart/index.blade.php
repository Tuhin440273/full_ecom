@extends('website.master')

@section('title')
    Cart Page
@endsection

@section('body')
    <section class="banner" style="background-image: url({{asset('/')}}website/assets/img/banner.jpg);">
        <div class="container">
            <div class="banner-stley">
                <h1>Cart</h1>
                <p>Your cart looks fabulous… just like you!</p>
                <ol class="breadcrumb">
                    <li class="breadcrumb-item">
                        <a href="index.html">Home</a>
                    </li>
                    <li class="breadcrumb-item active" aria-current="page">Cart</li>
                </ol>
            </div>
        </div>
    </section>
    <section class="gap">
        <div class="container">
            <div class="row">
                <div class="col-lg-12 wow fadeInUp" data-wow-delay=".2s">
                    <div style="overflow-x:auto;overflow-y: hidden;">
                        <p class="text-success text-center">{{session('message')}}</p>
                        <table class="shop_table table-responsive">
                            <thead>
                            <tr>
                                <th class="product-name">Product Detail</th>
                                <th class="product-quantity">Quantity</th>
                                <th class="product-subtotal">Total Price</th>
                                <th class="product-subtotal">Remove</th>
                            </tr>
                            </thead>
                            <tbody>
                            @php($sum=0)
                            @foreach($cart_products as $cart_product)
                                <tr class="product">
                                    <td class="product-name">
                                        <img src="{{asset($cart_product->options->image)}}" alt="img">
                                        <div>
                                            <a href="#">{{$cart_product->name}}</a>
                                            <span> {{$cart_product->price}} </span>
                                            <div class="product-size">Size: Large</div>
                                        </div>
                                    </td>
                                    <td class="product-quantity">
                                        <div class="wrap">
                                            <form class="" action="{{ route('cart.update', $cart_product->rowId) }}" method="post">
                                                @csrf
                                                <div class="input-group">
                                                    <input class="form-control" type="number" name="qty" value="{{$cart_product->qty}}" min="1"/>
                                                    <input type="submit" class="btn btn-success btn-sm" value="Update"/>
                                                </div>
                                            </form>
                                        </div>
                                    </td>
                                    <td class="product-price">
                                                <span class="woocommerce-Price-amount">
                                                    <bdi>
                                                        <span class="woocommerce-Price-currencySymbol">TK</span> {{$cart_product->price * $cart_product->qty}}
                                                    </bdi>
                                                </span>
                                    </td>
                                    <td>
                                        <a href="{{ route('cart.remove', ['rowId' => $cart_product->rowId]) }}" class="btn btn-danger btn-sm" onclick="return confirm('Are you sure to delete this..');">Remove</a>
                                    </td>
                                </tr>
                                @php($sum = $sum + ($cart_product->price * $cart_product->qty))
                            @endforeach
                            </tbody>
                        </table>
                    </div>
                </div>
                <div class="col-lg-5 wow fadeInUp" data-wow-delay=".2s">
                    <div class="coupon-area">
                        <h3>Apply Coupon</h3>
                        <div class="coupon">
                            <input type="text" name="coupon_code" class="input-text" placeholder="Coupon code">
                            <button type="submit" class="theme-btn">
                                <span class="btn-wrap">
                                  <span class="text-one"> Apply coupon</span>
                                  <span class="text-two"> Apply coupon</span>
                                </span>
                            </button>
                        </div>
                    </div>
                </div>
                <div class="col-lg-7 wow fadeInUp" data-wow-delay=".4s">
                    <div class="cart_totals">
                        <h4>Cart Totals</h4>
                        <table class="shop_table_responsive">
                            <tbody>
                            <tr class="cart-subtotal">
                                <th>Subtotal:</th>
                                <td>
                                  <span class="woocommerce-Price-amount">
                                  <bdi>
                                      <span class="woocommerce-Price-currencySymbol">TK </span>
                                      <span id="subTotal">{{$sum}}</span>
                                  </bdi>
                                  </span>
                                </td>
                            </tr>
                            <tr class="Shipping">
                                <th>Tax Amount (15%): </th>
                                <td>
                                  <span class="woocommerce-Price-currencySymbol">TK. </span>
                                  <span id="taxAmount">{{ $taxAmount =  $sum * (0.15) }}</span>
                                </td>
                            </tr>
                            <tr class="Shipping">
                                <th>Shipping:</th>
                                <td>
                                  <span class="woocommerce-Price-amount amount">
                                      <label><input type="radio" name="shipping_cost" checked value="60"/>  Inside dhaka (60)</label>
                                      <label><input type="radio" name="shipping_cost" value="100"/> Outside dhaka (100)</label>
                                  </span>
                                </td>
                            </tr>
                            <tr class="Total">
                                <th>Total:</th>
                                <td>
                                  <span class="woocommerce-Price-amount">
                                  <bdi>
                                      <span>TK. </span>
                                      <span id="totalPayable">{{ $totalPayable = $sum + $taxAmount + 60 }}</span>
                                  </bdi>
                                  </span>
                                </td>
                            </tr>
                            </tbody>
                        </table>

                        <?php

                            Session::put('order_total', $totalPayable);
                            Session::put('tax_total', $taxAmount);
                            Session::put('shipping_total', 60);

                        ?>

                        <div class="wc-proceed-to-checkout">
                            <a href="{{route('checkout.page')}}" class="theme-btn">
                        <span class="btn-wrap">
                          <span class="text-one">Checkout</span>
                          <span class="text-two">Checkout</span>
                        </span>
                            </a>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </section>
@endsection
