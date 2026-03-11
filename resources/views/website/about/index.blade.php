@extends('website.master')

@section('title', 'About Us - EliteCart')

@section('body')

    <section class="banner" style="background-image: url({{asset('/')}}website/assets/img/banner.jpg);">
        <div class="container">
            <div class="banner-stley">
                <h1>About Us</h1>
                <p>Get to Know EliteCart</p>
                <ol class="breadcrumb">
                    <li class="breadcrumb-item">
                        <a href="{{ route('website.home') }}">Home</a>
                    </li>
                    <li class="breadcrumb-item active" aria-current="page">About</li>
                </ol>
            </div>
        </div>
    </section>

    <!-- Who We Are -->
    <section class="gap">
        <div class="container">
            <div class="row align-items-center">
                <div class="col-lg-6 wow fadeInUp" data-wow-delay=".2s">
                    <img src="{{asset('/')}}website/assets/img/lookbook-img-1.jpg" alt="About EliteCart" style="width: 100%; border-radius: 8px;">
                </div>
                <div class="col-lg-6 wow fadeInUp" data-wow-delay=".4s">
                    <div style="padding-left: 30px;">
                        <span style="text-transform: uppercase; color: #D9380C; font-weight: 600; font-size: 14px; display: block; margin-bottom: 10px;">Who We Are</span>
                        <h2 style="font-size: 40px; font-weight: bold; margin-bottom: 20px;">We Are EliteCart</h2>
                        <p style="color: #666; line-height: 1.8; margin-bottom: 15px;">
                            EliteCart is a premium online fashion destination offering the latest in clothing, accessories, and lifestyle products. 
                            We believe that fashion should be accessible to everyone without compromising on quality or style.
                        </p>
                        <p style="color: #666; line-height: 1.8; margin-bottom: 25px;">
                            Founded with a passion for excellence, we have grown from a small startup to one of the most trusted 
                            e-commerce platforms in Bangladesh. Our dedicated team works tirelessly to bring you the best products 
                            at competitive prices, ensuring a seamless shopping experience every time.
                        </p>
                        <a href="{{ route('website.all.product') }}" class="theme-btn">
                            <span class="btn-wrap">
                                <span class="text-one">Shop Now</span>
                                <span class="text-two">Shop Now</span>
                            </span>
                        </a>
                    </div>
                </div>
            </div>
        </div>
    </section>

    <!-- Our Mission & Vision -->
    <section class="gap" style="background-color: #F6F6F6;">
        <div class="container">
            <div class="heading wow fadeInUp" data-wow-delay=".2s">
                <span>What Drives Us</span>
                <h2>Our Mission & Vision</h2>
            </div>
            <div class="row g-4">
                <div class="col-lg-4 wow fadeInUp" data-wow-delay=".2s">
                    <div style="background: #fff; padding: 40px 30px; border-radius: 8px; text-align: center; height: 100%; border-bottom: 3px solid #D9380C;">
                        <i class="fa-solid fa-bullseye" style="font-size: 40px; color: #D9380C; margin-bottom: 20px;"></i>
                        <h3 style="font-size: 22px; font-weight: bold; margin-bottom: 15px;">Our Mission</h3>
                        <p style="color: #666; line-height: 1.8;">
                            To provide high-quality, affordable fashion products to our customers while delivering an exceptional 
                            online shopping experience with fast delivery and outstanding customer service.
                        </p>
                    </div>
                </div>
                <div class="col-lg-4 wow fadeInUp" data-wow-delay=".4s">
                    <div style="background: #fff; padding: 40px 30px; border-radius: 8px; text-align: center; height: 100%; border-bottom: 3px solid #D9380C;">
                        <i class="fa-solid fa-eye" style="font-size: 40px; color: #D9380C; margin-bottom: 20px;"></i>
                        <h3 style="font-size: 22px; font-weight: bold; margin-bottom: 15px;">Our Vision</h3>
                        <p style="color: #666; line-height: 1.8;">
                            To become the leading e-commerce platform in South Asia, known for our curated selection 
                            of fashion products, sustainable practices, and commitment to customer satisfaction.
                        </p>
                    </div>
                </div>
                <div class="col-lg-4 wow fadeInUp" data-wow-delay=".6s">
                    <div style="background: #fff; padding: 40px 30px; border-radius: 8px; text-align: center; height: 100%; border-bottom: 3px solid #D9380C;">
                        <i class="fa-solid fa-heart" style="font-size: 40px; color: #D9380C; margin-bottom: 20px;"></i>
                        <h3 style="font-size: 22px; font-weight: bold; margin-bottom: 15px;">Our Values</h3>
                        <p style="color: #666; line-height: 1.8;">
                            Quality, integrity, and customer-first approach guide everything we do. We believe in building 
                            lasting relationships with our customers through trust and transparency.
                        </p>
                    </div>
                </div>
            </div>
        </div>
    </section>

    <!-- Why Choose Us (reusing the what-we-do pattern from home page) -->
    <section class="gap">
        <div class="container">
            <div class="heading wow fadeInUp" data-wow-delay=".2s">
                <span>Why Shop With Us</span>
                <h2>What Sets Us Apart</h2>
            </div>
            <div class="row g-4">
                <div class="col-lg-3 wow fadeInUp" data-wow-delay=".2s">
                    <div class="what-we-do">
                        <i><svg width="53" height="53" viewBox="0 0 53 53" fill="none" xmlns="http://www.w3.org/2000/svg">
                                <g clip-path="url(#clip0_2_16216)">
                                    <path d="M44.3387 33.051C46.5533 29.6876 47.8444 25.6646 47.8444 21.3448C47.8444 9.5752 38.2688 0 26.4992 0C14.7295 0 5.15435 9.5752 5.15435 21.3448C5.15435 25.6646 6.44547 29.6876 8.65973 33.051L0.310547 45.2274L9.86431 43.4462L11.6459 53L19.5196 41.5166C21.708 42.276 24.0561 42.6897 26.4992 42.6897C28.9427 42.6897 31.2908 42.276 33.4788 41.5166L41.3529 53L43.1341 43.4462L52.6878 45.2274L44.3387 33.051Z" fill="#D9380C" />
                                    <path d="M22.6942 26.0326L17.6154 20.9543L15.4068 23.1629L22.6942 30.4502L37.5919 15.5528L35.3833 13.3442L22.6942 26.0326Z" fill="#D9380C" />
                                </g>
                            </svg>
                        </i>
                        <div>
                            <h3>Certified</h3>
                            <p>Available certificates of authenticity</p>
                        </div>
                    </div>
                </div>
                <div class="col-lg-3 wow fadeInUp" data-wow-delay=".4s">
                    <div class="what-we-do">
                        <i class="fa-solid fa-truck-fast" style="font-size: 36px; color: #D9380C;"></i>
                        <div>
                            <h3>Fast Delivery</h3>
                            <p>Quick and reliable shipping nationwide</p>
                        </div>
                    </div>
                </div>
                <div class="col-lg-3 wow fadeInUp" data-wow-delay=".6s">
                    <div class="what-we-do">
                        <i class="fa-solid fa-headset" style="font-size: 36px; color: #D9380C;"></i>
                        <div>
                            <h3>24/7 Support</h3>
                            <p>Round the clock customer service</p>
                        </div>
                    </div>
                </div>
                <div class="col-lg-3 wow fadeInUp" data-wow-delay=".8s">
                    <div class="what-we-do">
                        <i class="fa-solid fa-rotate-left" style="font-size: 36px; color: #D9380C;"></i>
                        <div>
                            <h3>Easy Returns</h3>
                            <p>Hassle-free 30 day return policy</p>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </section>

@endsection
