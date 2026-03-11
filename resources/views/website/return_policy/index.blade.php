@extends('website.master')

@section('title', 'Returns Policy - EliteCart')

@section('body')

    <section class="banner" style="background-image: url({{asset('/')}}website/assets/img/banner.jpg);">
        <div class="container">
            <div class="banner-stley">
                <h1>Returns Policy</h1>
                <p>Shop with confidence — easy returns and exchanges</p>
                <ol class="breadcrumb">
                    <li class="breadcrumb-item">
                        <a href="{{ route('website.home') }}">Home</a>
                    </li>
                    <li class="breadcrumb-item active" aria-current="page">Returns Policy</li>
                </ol>
            </div>
        </div>
    </section>

    <section class="gap">
        <div class="container">
            <div class="row">
                <div class="col-lg-10 offset-lg-1">
                    <div style="background: #fff; padding: 40px; border-radius: 8px; border: 1px solid #f1f1f1;">
                        <h2 style="font-size: 28px; font-weight: 700; margin-bottom: 10px;">Our Returns & Refund Policy</h2>
                        <p style="color: #666; line-height: 1.8; margin-bottom: 20px;">At EliteCart, your satisfaction is our priority. If you're not completely satisfied with your purchase, we're here to help. Please read the details below to understand how returns, exchanges and refunds work.</p>

                        <h3 style="font-weight: 600; margin-top: 20px;">How long do I have to return an item?</h3>
                        <p style="color: #666;">You have 30 calendar days from the date you received the item to request a return or exchange.</p>

                        <h3 style="font-weight: 600; margin-top: 20px;">What items are eligible?</h3>
                        <ul style="color: #666; margin-left: 18px;">
                            <li>Items must be unused, in the same condition that you received them, and in the original packaging.</li>
                            <li>Some items (e.g., perishable goods, intimate items) may not be eligible — see product page for details.</li>
                        </ul>

                        <h3 style="font-weight: 600; margin-top: 20px;">How to start a return</h3>
                        <ol style="color: #666; margin-left: 18px;">
                            <li>Contact our customer support at <a href="mailto:niyd@gmail.com" style="color: #D9380C; font-weight:600;">niyd@gmail.com</a> or call <a href="callto:+8801843132099" style="color: #D9380C; font-weight:600;">+880 1843-132099</a>.</li>
                            <li>Provide your order number and reason for return. We will guide you through the next steps.</li>
                            <li>Pack the item securely and send it to the return address we provide.</li>
                        </ol>

                        <h3 style="font-weight: 600; margin-top: 20px;">Refunds</h3>
                        <p style="color: #666;">Once we receive and inspect your return, we'll notify you of the approval or rejection of your refund. If approved, refunds will be processed to the original payment method within 5-10 business days (processing times may vary by bank).</p>

                        <h3 style="font-weight: 600; margin-top: 20px;">Exchanges</h3>
                        <p style="color: #666;">If you'd like an exchange (size, color, or replacement), let us know when you contact support — we'll do our best to accommodate your request based on stock availability.</p>

                        <div style="margin-top: 30px; padding: 20px; background: #F6F6F6; border-radius: 8px;">
                            <strong style="color: #222;">Need help?</strong>
                            <p style="color: #666; margin: 8px 0 0;">If you have any questions about a return, feel free to <a href="{{ route('website.contact') }}" style="color: #D9380C; font-weight:600;">contact our support team</a>. We're happy to help.</p>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </section>

@endsection
