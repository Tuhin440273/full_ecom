@extends('admin.master')

@section('title')
    Manage Product
@endsection

@section('body')
    <!-- Start Content-->
    <div class="container-fluid">

        <div class="row">
            <div class="col-xl-12">
                <div class="card">
                    <div class="card-header">
                        <h4 class=".card-title">All Product Info</h4>
                    </div>
                    <div class="card-body">
                        <div class="table-responsive-sm">
                            <table class="table table-bordered table-centered mb-0">
                                <thead>
                                <tr>
                                    <th>Sl</th>
                                    <th>Name</th>
                                    <th>Stock Amount</th>
                                    <th>Selling Price</th>
                                    <th>Total Sale</th>
                                    <th>Image</th>
                                    <th>Action</th>
                                </tr>
                                </thead>
                                <tbody>
                                    @foreach($products as $product)
                                        <tr>
                                            <td>{{$loop->iteration}}</td>
                                            <td>{{$product->name}}</td>
                                            <td>{{$product->stock_amount}}</td>
                                            <td>{{$product->selling_price}}</td>
                                            <td>{{$product->sale_count}}</td>
                                            <td><img src="{{asset($product->image)}}" alt="" height="50"/></td>
                                            <td class="d-flex gap-1 h-100">
                                                <a href="{{ route('product.detail', ['id' => $product->id]) }}" class="btn btn-success btn-sm me-">Detail</a>
                                                <a href="{{ route('product.edit', ['id' => $product->id]) }}" class="btn btn-info btn-sm">Edit</a>
                                                <form action="{{ route('product.delete', ['id' => $product->id]) }}" method="post" >
                                                    @csrf
                                                    <button type="submit" class="btn btn-danger btn-sm h-100" onclick="return confirm('Are you sure to delete this..');">Delete</button>
                                                </form>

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
