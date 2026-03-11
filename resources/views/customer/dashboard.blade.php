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
                        <h1>My Dashboard</h1>
                        <hr/>
                        <table class="table table-bordered">
                            <tr>
                                <th>SL NO</th>
                                <th>Order Id</th>
                                <th>Order Total</th>
                                <th>Order Status</th>
                                <th>Action</th>
                            </tr>
                            @foreach($orders as $order)
                            <tr>
                                <td>{{$loop->iteration}}</td>
                                <td>{{$order->id}}</td>
                                <td>{{$order->order_total}}</td>
                                <td>{{$order->order_status}}</td>
                                <td>
                                    <a href="" class="btn btn-success btn-sm">Detail</a>
                                </td>
                            </tr>
                            @endforeach
                        </table>
                    </div>
                </div>
            </div>
        </div>
    </section>
@endsection
