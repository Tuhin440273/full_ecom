@extends('website.master')

@section('body')
    <section class="gap woocommerce-cart-section">
        <div class="container">
            <div class="row">
                <div class="col-md-3">
                    <div class="card card-body">
                        @include('customer.includes.sidebar-menu')
                    </div>
                </div>
                <div class="col-md-9">
                    <div class="card card-body">
                        <h1>My Change Password</h1>
                    </div>
                </div>
            </div>
        </div>
    </section>
@endsection
