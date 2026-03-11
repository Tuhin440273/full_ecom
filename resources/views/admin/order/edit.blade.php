@extends('admin.master')

@section('title')
    Order Edit
@endsection

@section('body')
    <!-- Start Content-->
    <div class="container-fluid">

        <div class="row">
            <div class="col-xl-12">
                <div class="card">
                    <div class="card-header">
                        <h4 class=".card-title">Order Edit</h4>
                    </div>
                    <div class="card-body">
                        <form action="{{route('order.update', $order->id)}}" method="POST" enctype="multipart/form-data">
                            @csrf
                            <div class="mb-3">
                                <label for="" class="form-label">Customer Info</label>
                                <input type="text" name="" readonly value="{{ $order->customer->name.' ( '. $order->customer->mobile .' ) ' }}" class="form-control"/>
                            </div>
                            <div class="mb-3">
                                <label class="form-label">Order Total</label>
                                <input type="text" name="" readonly value="{{ $order->order_total }}" class="form-control"/>
                            </div>
                            <div class="mb-3">
                                <label for="exampleInputPassword1" class="form-label">Delivery Address</label>
                                <textarea name="delivery_address" class="form-control" placeholder="Delivery Address"> {{ $order->delivery_address }} </textarea>
                            </div>
                            <div class="mb-3">
                                <label for="status" class="form-label">Order Status</label>
                                <select name="order_status" class="form-control">
                                    <option value="" selected disabled>---Select Order Status---</option>
                                    <option value="Pending" @selected($order->order_status == 'Pending')>Pending</option>
                                    <option value="Processing" @selected($order->order_status == 'Processing')>Processing</option>
                                    <option value="Complete" @selected($order->order_status == 'Complete')>Complete</option>
                                    <option value="Cancel" @selected($order->order_status == 'Cancel')>Cancel</option>
                                </select>
                            </div>
                            <div class="mb-3">
                                <label for="status" class="form-label">Courier Info</label>
                                <select name="courier_id" class="form-control">
                                    <option value="" selected disabled>---Select Courier Info---</option>
                                    <option value="1"  @selected($order->courier_id == 1)>SA Poribahan</option>
                                    <option value="2" @selected($order->courier_id == 2)>Korota</option>
                                    <option value="3" @selected($order->courier_id == 3)>Sundarban</option>
                                </select>
                            </div>
                            <button type="submit" class="btn btn-primary">Update</button>
                        </form>
                    </div> <!-- end card body-->
                </div> <!-- end card -->
            </div><!-- end col-->

        </div>
        <!-- end row-->
    </div> <!-- container -->
@endsection
