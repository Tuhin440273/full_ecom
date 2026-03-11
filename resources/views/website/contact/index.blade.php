@extends('website.master')

@section('title', 'Contact Us - EliteCart')

@section('body')

    <section class="banner" style="background-image: url({{asset('/')}}website/assets/img/banner.jpg);">
        <div class="container">
            <div class="banner-stley">
                <h1>Contact Us</h1>
                <p>We'd Love to Hear from You</p>
                <ol class="breadcrumb">
                    <li class="breadcrumb-item">
                        <a href="{{ route('website.home') }}">Home</a>
                    </li>
                    <li class="breadcrumb-item active" aria-current="page">Contact</li>
                </ol>
            </div>
        </div>
    </section>

    <!-- Contact Info Cards -->
    <section class="gap">
        <div class="container">
            <div class="row g-4">
                <div class="col-lg-4 wow fadeInUp" data-wow-delay=".2s">
                    <div style="background: #F6F6F6; padding: 40px 30px; border-radius: 8px; text-align: center; height: 100%; border-bottom: 3px solid #D9380C;">
                        <i class="fa-solid fa-phone" style="font-size: 36px; color: #D9380C; margin-bottom: 20px;"></i>
                        <h3 style="font-size: 22px; font-weight: bold; margin-bottom: 10px;">Call Us</h3>
                        <p style="color: #666; line-height: 1.8; margin-bottom: 5px;">Mon - Sat: 9:00 AM - 6:00 PM</p>
                        <a href="callto:+880 1843-132099" style="color: #D9380C; font-weight: 600; font-size: 18px;">+880 1843-132099</a>
                    </div>
                </div>
                <div class="col-lg-4 wow fadeInUp" data-wow-delay=".4s">
                    <div style="background: #F6F6F6; padding: 40px 30px; border-radius: 8px; text-align: center; height: 100%; border-bottom: 3px solid #D9380C;">
                        <i class="fa-solid fa-envelope" style="font-size: 36px; color: #D9380C; margin-bottom: 20px;"></i>
                        <h3 style="font-size: 22px; font-weight: bold; margin-bottom: 10px;">Email Us</h3>
                        <p style="color: #666; line-height: 1.8; margin-bottom: 5px;">We'll respond within 24 hours</p>
                        <a href="mailto:niyd@gmail.com" style="color: #D9380C; font-weight: 600; font-size: 18px;">niyd@gmail.com</a>
                    </div>
                </div>
                <div class="col-lg-4 wow fadeInUp" data-wow-delay=".6s">
                    <div style="background: #F6F6F6; padding: 40px 30px; border-radius: 8px; text-align: center; height: 100%; border-bottom: 3px solid #D9380C;">
                        <i class="fa-solid fa-location-dot" style="font-size: 36px; color: #D9380C; margin-bottom: 20px;"></i>
                        <h3 style="font-size: 22px; font-weight: bold; margin-bottom: 10px;">Visit Us</h3>
                        <p style="color: #666; line-height: 1.8; margin-bottom: 5px;">Come say hello at our office</p>
                        <span style="color: #D9380C; font-weight: 600; font-size: 18px;">Savar, Dhaka</span>
                    </div>
                </div>
            </div>
        </div>
    </section>

    <!-- Contact Form & Map -->
    <section class="gap no-top">
        <div class="container">
            <div class="row g-4 align-items-start">
                <div class="col-lg-6 wow fadeInUp" data-wow-delay=".2s">
                    <div style="background: #F6F6F6; padding: 40px; border-radius: 8px;">
                        <h2 style="font-size: 30px; font-weight: bold; margin-bottom: 10px;">Send Us a Message</h2>
                        <p style="color: #666; margin-bottom: 30px;">Have a question or feedback? Fill out the form below and we'll get back to you as soon as possible.</p>
                        <form>
                            <div class="row g-3">
                                <div class="col-md-6">
                                    <label style="font-weight: 600; margin-bottom: 8px; display: block;">Full Name</label>
                                    <input type="text" placeholder="Your Name" style="width: 100%; padding: 12px 18px; border: 1px solid #ddd; border-radius: 6px; outline: none; font-size: 14px;">
                                </div>
                                <div class="col-md-6">
                                    <label style="font-weight: 600; margin-bottom: 8px; display: block;">Email Address</label>
                                    <input type="email" placeholder="Your Email" style="width: 100%; padding: 12px 18px; border: 1px solid #ddd; border-radius: 6px; outline: none; font-size: 14px;">
                                </div>
                                <div class="col-md-6">
                                    <label style="font-weight: 600; margin-bottom: 8px; display: block;">Phone Number</label>
                                    <input type="text" placeholder="Your Phone" style="width: 100%; padding: 12px 18px; border: 1px solid #ddd; border-radius: 6px; outline: none; font-size: 14px;">
                                </div>
                                <div class="col-md-6">
                                    <label style="font-weight: 600; margin-bottom: 8px; display: block;">Subject</label>
                                    <input type="text" placeholder="Subject" style="width: 100%; padding: 12px 18px; border: 1px solid #ddd; border-radius: 6px; outline: none; font-size: 14px;">
                                </div>
                                <div class="col-12">
                                    <label style="font-weight: 600; margin-bottom: 8px; display: block;">Message</label>
                                    <textarea rows="5" placeholder="Write your message here..." style="width: 100%; padding: 12px 18px; border: 1px solid #ddd; border-radius: 6px; outline: none; font-size: 14px; resize: vertical;"></textarea>
                                </div>
                                <div class="col-12">
                                    <button type="submit" class="theme-btn" style="border: none; cursor: pointer;">
                                        <span class="btn-wrap">
                                            <span class="text-one">Send Message</span>
                                            <span class="text-two">Send Message</span>
                                        </span>
                                    </button>
                                </div>
                            </div>
                        </form>
                    </div>
                </div>
                <div class="col-lg-6 wow fadeInUp" data-wow-delay=".4s">
                    <div style="border-radius: 8px; overflow: hidden; height: 100%; min-height: 520px;">
                        <iframe 
                            src="https://www.google.com/maps/embed?pb=!1m18!1m12!1m3!1d29224.58237556895!2d90.23896!3d23.8583!2m3!1f0!2f0!3f0!3m2!1i1024!2i768!4f13.1!3m3!1m2!1s0x3755ebd3bef8d06d%3A0x50f44dcfba7e32b2!2sSavar%2C%20Dhaka!5e0!3m2!1sen!2sbd!4v1708300000000!5m2!1sen!2sbd" 
                            width="100%" 
                            height="100%" 
                            style="border: 0; min-height: 520px; border-radius: 8px;" 
                            allowfullscreen="" 
                            loading="lazy" 
                            referrerpolicy="no-referrer-when-downgrade">
                        </iframe>
                    </div>
                </div>
            </div>
        </div>
    </section>

    <!-- FAQ Section -->
    <section class="gap" style="background-color: #F6F6F6;">
    <div class="container">
        <div class="heading wow fadeInUp" data-wow-delay=".2s">
            <span>Got Questions?</span>
            <h2>Frequently Asked Questions</h2>
        </div>
        <div class="row justify-content-center">
            <div class="col-lg-8 wow fadeInUp" data-wow-delay=".4s">
                <div class="accordion faq-accordion" id="faqAccordion" style="background-color: transparent; padding: 0; width: 100%; border-radius: 0;">
                    
                    <div class="accordion-item" style="margin-bottom: 12px; border: 1px solid #eee; border-radius: 8px; overflow: hidden; padding-left: 0; padding-bottom: 0; background-color: #fff;">
                        <h2 class="accordion-header" style="font-size: inherit; padding-bottom: 0;">
                            <button class="accordion-button" type="button" data-bs-toggle="collapse" data-bs-target="#faq1" aria-expanded="true" style="font-weight: 600;">
                                How long does delivery take?
                            </button>
                        </h2>
                        <div id="faq1" class="accordion-collapse collapse show" data-bs-parent="#faqAccordion">
                            <div class="accordion-body" style="color: #666; opacity: 1 !important; visibility: visible !important; display: block !important;">
                                We typically deliver within 3-5 business days inside Dhaka and 5-7 business days outside Dhaka. Express delivery options are also available at checkout.
                            </div>
                        </div>
                    </div>

                    <div class="accordion-item" style="margin-bottom: 12px; border: 1px solid #eee; border-radius: 8px; overflow: hidden; padding-left: 0; padding-bottom: 0; background-color: #fff;">
                        <h2 class="accordion-header" style="font-size: inherit; padding-bottom: 0;">
                            <button class="accordion-button collapsed" type="button" data-bs-toggle="collapse" data-bs-target="#faq2" aria-expanded="false" style="font-weight: 600;">
                                What is your return policy?
                            </button>
                        </h2>
                        <div id="faq2" class="accordion-collapse collapse" data-bs-parent="#faqAccordion">
                            <div class="accordion-body" style="color: #666; opacity: 1 !important; visibility: visible !important; display: block !important;">
                                We offer a 30-day hassle-free return policy. If you are not satisfied with your purchase, you can return it within 30 days for a full refund or exchange. The item must be unused and in its original packaging.
                            </div>
                        </div>
                    </div>

                    <div class="accordion-item" style="margin-bottom: 12px; border: 1px solid #eee; border-radius: 8px; overflow: hidden; padding-left: 0; padding-bottom: 0; background-color: #fff;">
                        <h2 class="accordion-header" style="font-size: inherit; padding-bottom: 0;">
                            <button class="accordion-button collapsed" type="button" data-bs-toggle="collapse" data-bs-target="#faq3" aria-expanded="false" style="font-weight: 600;">
                                Do you offer cash on delivery?
                            </button>
                        </h2>
                        <div id="faq3" class="accordion-collapse collapse" data-bs-parent="#faqAccordion">
                            <div class="accordion-body" style="color: #666; opacity: 1 !important; visibility: visible !important; display: block !important;">
                                Yes! We accept Cash on Delivery (COD) for orders within Bangladesh. We also support online payments through bKash, Nagad, and major credit/debit cards.
                            </div>
                        </div>
                    </div>

                    <div class="accordion-item" style="margin-bottom: 12px; border: 1px solid #eee; border-radius: 8px; overflow: hidden; padding-left: 0; padding-bottom: 0; background-color: #fff;">
                        <h2 class="accordion-header" style="font-size: inherit; padding-bottom: 0;">
                            <button class="accordion-button collapsed" type="button" data-bs-toggle="collapse" data-bs-target="#faq4" aria-expanded="false" style="font-weight: 600;">
                                How can I track my order?
                            </button>
                        </h2>
                        <div id="faq4" class="accordion-collapse collapse" data-bs-parent="#faqAccordion">
                            <div class="accordion-body" style="color: #666; opacity: 1 !important; visibility: visible !important; display: block !important;">
                                Once your order is shipped, you will receive an SMS and email with a tracking number. You can also log into your account and check the order status from your dashboard.
                            </div>
                        </div>
                    </div>

                </div>
            </div>
        </div>
    </div>
</section>

@endsection
