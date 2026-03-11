@extends('website.master')

@section('title', 'Blog - EliteCart')

@section('body')

    <section class="banner" style="background-image: url({{asset('/')}}website/assets/img/banner.jpg);">
        <div class="container">
            <div class="banner-stley">
                <h1>Our Blog</h1>
                <p>Latest News, Tips & Fashion Trends</p>
                <ol class="breadcrumb">
                    <li class="breadcrumb-item">
                        <a href="{{ route('website.home') }}">Home</a>
                    </li>
                    <li class="breadcrumb-item active" aria-current="page">Blog</li>
                </ol>
            </div>
        </div>
    </section>

    <section class="gap">
        <div class="container">
            <div class="heading wow fadeInUp" data-wow-delay=".2s">
                <span>Stay Updated with EliteCart</span>
                <h2>Latest Articles</h2>
            </div>
            <div class="row g-4">
                <!-- Blog Post 1 -->
                <div class="col-lg-4 col-md-6 wow fadeInUp" data-wow-delay=".2s">
                    <div class="blog-card" style="border: 1px solid #eee; border-radius: 8px; overflow: hidden; transition: all 0.3s;">
                        <div style="overflow: hidden;">
                            <img src="{{asset('/')}}website/assets/img/one-hero-img1.jpg" alt="blog" style="width: 100%; height: 250px; object-fit: cover; transition: transform 0.3s;">
                        </div>
                        <div style="padding: 24px;">
                            <div style="display: flex; align-items: center; gap: 15px; margin-bottom: 12px;">
                                <span style="color: #D9380C; font-weight: 600; font-size: 13px; text-transform: uppercase;">Fashion</span>
                                <span style="color: #999; font-size: 13px;"><i class="fa-regular fa-calendar"></i> Feb 18, 2026</span>
                            </div>
                            <h3 style="font-size: 20px; font-weight: bold; margin-bottom: 12px; line-height: 1.4;">
                                <a href="#" style="color: #222;">Top 10 Fashion Trends You Need to Know in 2026</a>
                            </h3>
                            <p style="color: #666; font-size: 14px; line-height: 1.7; margin-bottom: 16px;">
                                Discover the hottest fashion trends that are dominating the style scene this year. From bold colors to minimalist designs...
                            </p>
                            <a href="#" style="color: #D9380C; font-weight: 600; font-size: 14px;">Read More <i class="fa-solid fa-arrow-right" style="margin-left: 5px;"></i></a>
                        </div>
                    </div>
                </div>

                <!-- Blog Post 2 -->
                <div class="col-lg-4 col-md-6 wow fadeInUp" data-wow-delay=".4s">
                    <div class="blog-card" style="border: 1px solid #eee; border-radius: 8px; overflow: hidden; transition: all 0.3s;">
                        <div style="overflow: hidden;">
                            <img src="{{asset('/')}}website/assets/img/one-hero-img2.jpg" alt="blog" style="width: 100%; height: 250px; object-fit: cover; transition: transform 0.3s;">
                        </div>
                        <div style="padding: 24px;">
                            <div style="display: flex; align-items: center; gap: 15px; margin-bottom: 12px;">
                                <span style="color: #D9380C; font-weight: 600; font-size: 13px; text-transform: uppercase;">Style Guide</span>
                                <span style="color: #999; font-size: 13px;"><i class="fa-regular fa-calendar"></i> Feb 15, 2026</span>
                            </div>
                            <h3 style="font-size: 20px; font-weight: bold; margin-bottom: 12px; line-height: 1.4;">
                                <a href="#" style="color: #222;">How to Build a Capsule Wardrobe That Works for You</a>
                            </h3>
                            <p style="color: #666; font-size: 14px; line-height: 1.7; margin-bottom: 16px;">
                                Learn the art of creating a versatile wardrobe with fewer pieces that mix and match effortlessly for any occasion...
                            </p>
                            <a href="#" style="color: #D9380C; font-weight: 600; font-size: 14px;">Read More <i class="fa-solid fa-arrow-right" style="margin-left: 5px;"></i></a>
                        </div>
                    </div>
                </div>

                <!-- Blog Post 3 -->
                <div class="col-lg-4 col-md-6 wow fadeInUp" data-wow-delay=".6s">
                    <div class="blog-card" style="border: 1px solid #eee; border-radius: 8px; overflow: hidden; transition: all 0.3s;">
                        <div style="overflow: hidden;">
                            <img src="{{asset('/')}}website/assets/img/one-hero-img3.jpg" alt="blog" style="width: 100%; height: 250px; object-fit: cover; transition: transform 0.3s;">
                        </div>
                        <div style="padding: 24px;">
                            <div style="display: flex; align-items: center; gap: 15px; margin-bottom: 12px;">
                                <span style="color: #D9380C; font-weight: 600; font-size: 13px; text-transform: uppercase;">Shopping Tips</span>
                                <span style="color: #999; font-size: 13px;"><i class="fa-regular fa-calendar"></i> Feb 10, 2026</span>
                            </div>
                            <h3 style="font-size: 20px; font-weight: bold; margin-bottom: 12px; line-height: 1.4;">
                                <a href="#" style="color: #222;">Smart Shopping: Save Money Without Compromising on Style</a>
                            </h3>
                            <p style="color: #666; font-size: 14px; line-height: 1.7; margin-bottom: 16px;">
                                Explore expert tips for finding the best deals, using promo codes wisely, and investing in quality pieces that last...
                            </p>
                            <a href="#" style="color: #D9380C; font-weight: 600; font-size: 14px;">Read More <i class="fa-solid fa-arrow-right" style="margin-left: 5px;"></i></a>
                        </div>
                    </div>
                </div>

                <!-- Blog Post 4 -->
                <div class="col-lg-4 col-md-6 wow fadeInUp" data-wow-delay=".2s">
                    <div class="blog-card" style="border: 1px solid #eee; border-radius: 8px; overflow: hidden; transition: all 0.3s;">
                        <div style="overflow: hidden;">
                            <img src="{{asset('/')}}website/assets/img/lookbook-img-1.jpg" alt="blog" style="width: 100%; height: 250px; object-fit: cover; transition: transform 0.3s;">
                        </div>
                        <div style="padding: 24px;">
                            <div style="display: flex; align-items: center; gap: 15px; margin-bottom: 12px;">
                                <span style="color: #D9380C; font-weight: 600; font-size: 13px; text-transform: uppercase;">Lifestyle</span>
                                <span style="color: #999; font-size: 13px;"><i class="fa-regular fa-calendar"></i> Feb 05, 2026</span>
                            </div>
                            <h3 style="font-size: 20px; font-weight: bold; margin-bottom: 12px; line-height: 1.4;">
                                <a href="#" style="color: #222;">The Ultimate Guide to Accessorizing Like a Pro</a>
                            </h3>
                            <p style="color: #666; font-size: 14px; line-height: 1.7; margin-bottom: 16px;">
                                From watches to bags, learn how the right accessories can transform any outfit from simple to stunning...
                            </p>
                            <a href="#" style="color: #D9380C; font-weight: 600; font-size: 14px;">Read More <i class="fa-solid fa-arrow-right" style="margin-left: 5px;"></i></a>
                        </div>
                    </div>
                </div>

                <!-- Blog Post 5 -->
                <div class="col-lg-4 col-md-6 wow fadeInUp" data-wow-delay=".4s">
                    <div class="blog-card" style="border: 1px solid #eee; border-radius: 8px; overflow: hidden; transition: all 0.3s;">
                        <div style="overflow: hidden;">
                            <img src="{{asset('/')}}website/assets/img/img-slider-1.jpg" alt="blog" style="width: 100%; height: 250px; object-fit: cover; transition: transform 0.3s;">
                        </div>
                        <div style="padding: 24px;">
                            <div style="display: flex; align-items: center; gap: 15px; margin-bottom: 12px;">
                                <span style="color: #D9380C; font-weight: 600; font-size: 13px; text-transform: uppercase;">Seasonal</span>
                                <span style="color: #999; font-size: 13px;"><i class="fa-regular fa-calendar"></i> Jan 28, 2026</span>
                            </div>
                            <h3 style="font-size: 20px; font-weight: bold; margin-bottom: 12px; line-height: 1.4;">
                                <a href="#" style="color: #222;">Winter Wardrobe Essentials Every Woman Should Own</a>
                            </h3>
                            <p style="color: #666; font-size: 14px; line-height: 1.7; margin-bottom: 16px;">
                                Stay warm and stylish with our curated list of must-have winter pieces that combine comfort with elegance...
                            </p>
                            <a href="#" style="color: #D9380C; font-weight: 600; font-size: 14px;">Read More <i class="fa-solid fa-arrow-right" style="margin-left: 5px;"></i></a>
                        </div>
                    </div>
                </div>

                <!-- Blog Post 6 -->
                <div class="col-lg-4 col-md-6 wow fadeInUp" data-wow-delay=".6s">
                    <div class="blog-card" style="border: 1px solid #eee; border-radius: 8px; overflow: hidden; transition: all 0.3s;">
                        <div style="overflow: hidden;">
                            <img src="{{asset('/')}}website/assets/img/categories-img-1.jpg" alt="blog" style="width: 100%; height: 250px; object-fit: cover; transition: transform 0.3s;">
                        </div>
                        <div style="padding: 24px;">
                            <div style="display: flex; align-items: center; gap: 15px; margin-bottom: 12px;">
                                <span style="color: #D9380C; font-weight: 600; font-size: 13px; text-transform: uppercase;">Sustainability</span>
                                <span style="color: #999; font-size: 13px;"><i class="fa-regular fa-calendar"></i> Jan 20, 2026</span>
                            </div>
                            <h3 style="font-size: 20px; font-weight: bold; margin-bottom: 12px; line-height: 1.4;">
                                <a href="#" style="color: #222;">Sustainable Fashion: Why Quality Over Quantity Matters</a>
                            </h3>
                            <p style="color: #666; font-size: 14px; line-height: 1.7; margin-bottom: 16px;">
                                Explore how choosing sustainable, high-quality fashion can make a positive impact on both your wardrobe and the planet...
                            </p>
                            <a href="#" style="color: #D9380C; font-weight: 600; font-size: 14px;">Read More <i class="fa-solid fa-arrow-right" style="margin-left: 5px;"></i></a>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </section>

@endsection
