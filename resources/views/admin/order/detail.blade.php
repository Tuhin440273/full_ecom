@extends('admin.master')

@section('title')
     Order Detail
@endsection

@section('body')
    <!-- Start Content-->
    <div class="container-fluid">

        <div class="row">
            <div class="col-xl-12">
                <div class="card">
                    <div class="card-header">
                        <h4 class=".card-title">Order Detail</h4>
                    </div>
                    <div class="card-body">
                        <h1>Order Basic Info</h1>
                        <div class="table-responsive-sm">
                            <table class="table table-striped table-centered mb-0">
                                <tr>
                                    <th>Order Id</th>
                                    <td>{{ $order->id }}</td>
                                </tr>
                                <tr>
                                    <th>Order Date</th>
                                    <td>{{ $order->order_date }}</td>
                                </tr>
                                <tr>
                                    <th>Order Status</th>
                                    <td>{{ $order->order_status }}</td>
                                </tr>
                                <tr>
                                    <th>Order Total</th>
                                    <td>{{ $order->order_total }}</td>
                                </tr>
                                <tr>
                                    <th>Tax Total</th>
                                    <td>{{ $order->tax_total }}</td>
                                </tr>
                                <tr>
                                    <th>Shipping Cost</th>
                                    <td>{{ $order->shipping_total }}</td>
                                </tr>
                                <tr>
                                    <th>Delivery Address</th>
                                    <td>{{ $order->delivery_address }}</td>
                                </tr>
                                <tr>
                                    <th>Payment Method</th>
                                    <td>{{ $order->payment_method }}</td>
                                </tr>
                                <tr>
                                    <th>Payment Date</th>
                                    <td>{{ $order->payment_date }}</td>
                                </tr>
                                <tr>
                                    <th>Payment Amount</th>
                                    <td>{{ $order->payment_amount }}</td>
                                </tr>
                                <tr>
                                    <th>Delivery Status</th>
                                    <td>{{ $order->delivery_date }}</td>
                                </tr>
                                <tr>
                                    <th>Delivery Status</th>
                                    <td>{{ $order->delivery_date }}</td>
                                </tr>
                                <tr>
                                    <th>Payment Status</th>
                                    <td>{{ $order->payment_status }}</td>
                                </tr>
                                <tr>
                                    <th>Transaction Id</th>
                                    <td>{{ $order->transaction_id }}</td>
                                </tr>
                                <tr>
                                    <th>Currency</th>
                                    <td>{{ $order->currency }}</td>
                                </tr>
                                <tr>
                                    <th>Customer Info</th>
                                    <td><b>Name : </b> {{ $order->customer->name }}, <b>Mobile : </b> {{ $order->customer->mobile }}, </td>
                                </tr>
                            </table>
                        </div> <!-- end table-responsive-->
                    </div>
                    <div class="card-body">
                        <h1>Order Product Info</h1>
                        <div class="table-responsive-sm">
                            <table class="table table-striped table-centered mb-0">
                                <thead>
                                <tr>
                                    <th>Sl</th>
                                    <th>Product ID</th>
                                    <th>Product Name</th>
                                    <th>Product Price</th>
                                    <th>Product Quantity</th>
                                    <th>Total Price</th>
                                </tr>
                                </thead>
                                <tbody>
                                    @foreach($order->orderDetail as $orderDetail)
                                        <tr>
                                            <td>{{$loop->iteration}}</td>
                                            <td>{{$orderDetail->product_id}}</td>
                                            <td>{{$orderDetail->product_name}}</td>
                                            <td>{{$orderDetail->product_price}}</td>
                                            <td>{{$orderDetail->product_qty}}</td>
                                            <td>{{$orderDetail->product_qty * $orderDetail->product_price}}</td>
                                        </tr>
                                    @endforeach
                                </tbody>
                            </table>
                        </div> <!-- end table-responsive-->
                    </div> <!-- end card body-->
                </div> <!-- end card -->
            </div><!-- end col-->

        </div>
        <!-- end row-->
    </div> <!-- container -->
@endsection
