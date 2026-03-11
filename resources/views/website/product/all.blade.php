@extends('website.master')

@section('body')


    <section class="banner" style="background-image: url({{asset('/')}}website/assets/img/banner.jpg);">
        <div class="container">
            <div class="banner-stley">
                <h1>All Products</h1>
                <p>Everything You Need to Know</p>
                <ol class="breadcrumb">
                    <li class="breadcrumb-item">
                        <a href="index.html">Home</a>
                    </li>
                    <li class="breadcrumb-item">
                        <a href="#">Shop</a>
                    </li>
                    <li class="breadcrumb-item active" aria-current="page">Our Products</li>
                </ol>
            </div>
        </div>
    </section>
    <section class="our-products-two gap">
        <div class="container">
            <div class="row">
                <div class="col">
                    <div class="row g-4">
                        @foreach($products as $product)
                            <div class="col-xl-3 col-md-6 wow fadeInUp" data-wow-delay=".2s">
                                <div class="product-elevate">
                                    <div class="product-elevate-style">
                                        <img src="{{asset($product->image)}}" alt="img" height="330"/>
                                        <div class="product-content">
                                            <span>Add Size</span>
                                            <div class="btn-group product-size">
                                                <div>
                                                    <input class="btn-check" id="btnradio101" type="radio" checked="" name="btnradio2">
                                                    <label class="btn" for="btnradio101">xs</label>
                                                </div>
                                                <div>
                                                    <input class="btn-check" id="btnradiol02" type="radio" checked="" name="btnradio2">
                                                    <label class="btn" for="btnradiol02">s</label>
                                                </div>
                                                <div>
                                                    <input class="btn-check" id="btnradiol03" type="radio" checked="" name="btnradio2">
                                                    <label class="btn" for="btnradiol03">m</label>
                                                </div>
                                                <div>
                                                    <input class="btn-check" id="btnradiol04" type="radio" checked="" name="btnradio2">
                                                    <label class="btn" for="btnradiol04">l</label>
                                                </div>
                                                <div>
                                                    <input class="btn-check" id="btnradiol05" type="radio" checked="" name="btnradio2">
                                                    <label class="btn" for="btnradiol05">xl</label>
                                                </div>
                                            </div>
                                            <form action="{{route('cart.add', ['id' => $product->id])}}" method="POST">
                                                @csrf
                                                <input type="hidden" name="qty" value="1">
                                                <button type="submit" class="theme-btn" style="border:none; cursor:pointer;">
                                                    <span class="btn-wrap">
                                                        <span class="text-one">Add to Cart</span>
                                                        <span class="text-two">Add to Cart</span>
                                                    </span>
                                                </button>
                                            </form>
                                        </div>
                                        <div class="wishlist">
                                            <a href="#">
                                                <i class="fa-regular fa-heart"></i>
                                            </a>
                                        </div>
                                    </div>
                                    <div class="product-elevate-bottom">
                                        <div>
                                            <h3><a href="{{route('website.product', ['id' => $product->id])}}">{{$product->name}}</a></h3>
                                            <span class="price"> TK. {{$product->selling_price}} <del> TK. {{$product->regular_price}} </del></span>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        @endforeach
                        <ul class="pagination mt-5">
                            <li><a class="page-btn disabled"><i class="fa-solid fa-angles-left"></i></a></li>
                            <li><a href="#" class="page-link">01</a></li>
                            <li><a href="#" class="page-link active">02</a></li>
                            <li><a href="#" class="page-link">03</a></li>
                            <li><span class="dots">......</span></li>
                            <li><a href="#" class="page-link">08</a></li>
                            <li><a class="page-btn"><i class="fa-solid fa-angles-right"></i></a></li>
                        </ul>
                    </div>
                </div>
            </div>
        </div>
    </section>
@endsection
