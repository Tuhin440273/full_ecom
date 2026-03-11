@extends('admin.master')

@section('title')
    Manage Order
@endsection

@section('body')
    <!-- Start Content-->
    <div class="container-fluid">

        <div class="row">
            <div class="col-xl-12">
                <div class="card">
                    <div class="card-header">
                        <h4 class=".card-title">Manage Order</h4>
                    </div>
                    <div class="card-body">
                        <div class="table-responsive-sm">
                            <table class="table table-striped table-centered mb-0">
                                <thead>
                                <tr>
                                    <th>Sl</th>
                                    <th>Order ID</th>
                                    <th>Order Date</th>
                                    <th>Order Total</th>
                                    <th>Order Status</th>
                                    <th>Customer Info</th>
                                    <th>Action</th>
                                </tr>
                                </thead>
                                <tbody>
                                @foreach($orders as $order)
                                    <tr>
                                        <td>{{$loop->iteration}}</td>
                                        <td>{{$order->id}}</td>
                                        <td>{{$order->order_date}}</td>
                                        <td>{{$order->order_total}}</td>
                                        <td>{{$order->order_status}}</td>
                                        <td>
                                            <b>Name : </b>{{ $order->customer->name }} <br/>
                                            <b>Mobile : </b>{{ $order->customer->mobile }}
                                        </td>
                                        <td>
                                            <a href="{{route('order.detail', ['id' => $order->id])}}" class="btn btn-success btn-sm">Detail</a>
                                            <a href="{{route('order.edit', ['id' => $order->id])}}" class="btn btn-success btn-sm">Edit</a>
                                            <a href="{{route('order.invoice', ['id' => $order->id])}}" class="btn btn-success btn-sm">Invoice</a>
                                            <a href="{{route('order.delete', ['id' => $order->id])}}" class="btn btn-danger btn-sm">Delete</a>
                                        </td>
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
