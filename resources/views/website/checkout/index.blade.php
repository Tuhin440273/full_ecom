@extends('website.master')

@section('title')
    Checkout page
@endsection

@section('body')
<section class="banner" style="background-image: url({{asset('/')}}website/assets/img/banner.jpg);">
    <div class="container">
        <div class="banner-stley">
            <h1>Checkout</h1>
            <p>Your cart looks fabulous… just like you!</p>
            <ol class="breadcrumb">
                <li class="breadcrumb-item">
                    <a href="index.html">Home</a>
                </li>
                <li class="breadcrumb-item active" aria-current="page">Checkout</li>
            </ol>
        </div>
    </div>
</section>
<section class="gap woocommerce-cart-section">
    <div class="container">
        <form class="woocommerce-checkout-form" action="{{ route('checkout.new.order') }}" method="post">
            @csrf
            <div class="row">
                <div class="col-lg-7 wow fadeInUp" data-wow-delay=".2s">
                    <div class="tab-content" id="v-pills-tabContent">
                        <div class="tab-pane fade show active" id="v-pills-home" role="tabpanel"
                            aria-labelledby="v-pills-home-tab">
                            <div class="information">
                                <h3>Please complete your order checkout information</h3>
                                <div class="row">
                                    @if(!Session::get('customer_id'))
                                        <div class="col-lg-12">
                                            <input type="text" name="name" placeholder="Full Name" />
                                        </div>
                                        <div class="col-lg-12">
                                            <input type="email" name="email" placeholder="Email Address" />
                                        </div>
                                        <div class="col-lg-12">
                                            <input type="number" name="mobile" placeholder="Phone Number" />
                                        </div>
                                    @endif
                                    <div class="col-lg-12">
                                        <input type="text" name="delivery_address" placeholder="Delivery Address" />
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                    <div id="payment" class="woocommerce-checkout-payment">
                        <ul class="wc_payment_methods payment_methods methods">

                            <li class="wc_payment_method payment_method_cod">
                                <input id="payment_method_cod" type="radio" class="input-radio" name="payment_method"
                                    value="online" required data-order_button_text="" />

                                <label for="payment_method_cod">
                                    Online Payment<img src="{{asset('/')}}website/assets/img/card.png" alt="card">
                                </label>

                            </li>

                            <li class="wc_payment_method payment_method_cheque">
                                <input id="payment_method_cheque" type="radio" class="input-radio" name="payment_method"
                                    value="cash" checked required data-order_button_text="" />

                                <label for="payment_method_cheque">
                                    Cash on Delivery <img src="{{asset('/')}}website/assets/img/dollar.png"
                                        alt="dollar"></label>

                            </li>
                        </ul>
                        <button type="submit" class="button alt theme-btn" name="woocommerce_checkout_place_order"
                            id="place_order">
                            <span class="btn-wrap">
                                <span class="text-one">Place Order</span>
                                <span class="text-two">Place Order</span>
                            </span>
                        </button>
                    </div>
                </div>
                <div class="col-lg-4 offset-lg-1 wow fadeInUp" data-wow-delay=".4s">
                    <ul class="cart-items">
                        @php($sum = 0)
                        @foreach(Cart::content() as $cartItem)
                        <li>
                            <div class="cart-items-img">
                                <img src="{{ asset($cartItem->options->image) }}" alt="{{ $cartItem->name }}">
                                <span>{{ $cartItem->qty }}</span>
                            </div>
                            <div>
                                <a href="#">{{ $cartItem->name }}</a>
                                <span>{{ number_format($cartItem->price, 2) }} ৳</span>
                            </div>
                        </li>
                        @php($sum = $sum + ($cartItem->price * $cartItem->qty))
                        @endforeach
                    </ul>

                    <div class="coupon-area">
                        <h3>Apply Coupon</h3>
                        <div class="coupon">
                            <input type="text" name="coupon_code" class="input-text" placeholder="Coupon code">
                            <button type="submit" class="theme-btn">
                                <span class="btn-wrap">
                                    <span class="text-one"> Apply </span>
                                    <span class="text-two"> Apply </span>
                                </span>
                            </button>
                        </div>
                    </div>

                    <div class="cart_totals">
                        <table class="shop_table_responsive">
                            <tbody>
                                <tr class="cart-subtotal">
                                    <th>Subtotal:</th>
                                    <td>
                                        <span class="woocommerce-Price-amount">
                                            <bdi>{{ number_format($sum, 2) }} TK</bdi>
                                        </span>
                                    </td>
                                </tr>
                                <tr class="Shipping">
                                    <th>Tax:</th>
                                    <td>
                                        {{-- যদি ভ্যাট ১০% ধরতে চান --}}
                                        @php($tax = ($sum * 10) / 100)
                                        <span class="woocommerce-Price-amount amount">{{ number_format($tax, 2) }}
                                            TK</span>
                                    </td>
                                </tr>
                                <tr class="Shipping">
                                    <th>Shipping:</th>
                                    <td>
                                        {{-- শিপিং চার্জ আপাতত ১০০ টাকা ধরলাম --}}
                                        @php($shipping = 100)
                                        <span class="woocommerce-Price-amount amount">{{ number_format($shipping, 2) }}
                                            TK</span>
                                    </td>
                                </tr>
                                <tr class="Total">
                                    <th>Total:</th>
                                    <td>
                                        <span class="woocommerce-Price-amount">
                                            <bdi>
                                                @php($grandTotal = $sum + $tax + $shipping)
                                                {{ number_format($grandTotal, 2) }} TK
                                            </bdi>
                                        </span>
                                        {{-- এই ডাটাগুলো সেশনে রাখা জরুরি কারণ আপনার CheckoutController এগুলো ডাটাবেসে
                                        সেভ করবে --}}
                                        @php(Session::put('order_total', $grandTotal))
                                        @php(Session::put('tax_total', $tax))
                                        @php(Session::put('shipping_total', $shipping))
                                    </td>
                                </tr>
                            </tbody>
                        </table>
                    </div>
                </div>
            </div>
        </form>
    </div>
</section>
@endsection