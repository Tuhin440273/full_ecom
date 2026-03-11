@extends('admin.master')

@section('title')
    Edit Product
@endsection

@section('body')
    <!-- Start Content-->
    <div class="container-fluid">
        <div class="row">
            <div class="col-lg-12">
                <div class="card">
                    <div class="card-header">
                        <h4 class=".card-title">Update Product Form</h4>
                    </div>
                    <div class="card-body">
                        <p class="text-center text-success">{{session('message')}}</p>
                        <form action="{{route('product.update', $product->id)}}" method="POST" enctype="multipart/form-data">
                            @csrf
                            <div class="mb-3">
                                <label for="status" class="form-label">Category Name</label>
                                <select name="category_id" class="form-control" onchange="getSubCategory(this.value)">
                                    <option value="" selected disabled>---select Category---</option>
                                    @foreach($categories as $category)
                                        <option value="{{$category->id}}" @selected($category->id == $product->category_id)>{{$category->name}}</option>
                                    @endforeach
                                </select>
                                <p class="text-danger">{{ $errors->has('category_id') ? $errors->first('category_id') : '' }}</p>
                            </div>
                            <div class="mb-3">
                                <label for="status" class="form-label">Sub Category Name</label>
                                <select name="sub_category_id" class="form-control" id="subCategory">
                                    <option value="" selected disabled>---Select Sub Category---</option>
                                    @foreach($sub_categories as $sub_category)
                                        <option value="{{$sub_category->id}}" @selected($sub_category->id == $product->sub_category_id)>{{$sub_category->name}}</option>
                                    @endforeach
                                </select>
                                <p class="text-danger">{{ $errors->has('sub_category_id') ? $errors->first('sub_category_id') : '' }}</p>
                            </div>
                            <div class="mb-3">
                                <label for="status" class="form-label">Brand Name</label>
                                <select name="brand_id" class="form-control">
                                    <option value="" selected disabled>---Select Brand---</option>
                                    @foreach($brands as $brand)
                                        <option value="{{$brand->id}}" @selected($brand->id == $product->brand_id)>{{$brand->name}}</option>
                                    @endforeach
                                </select>
                                <p class="text-danger">{{ $errors->has('brand_id') ? $errors->first('brand_id') : '' }}</p>
                            </div>
                            <div class="mb-3">
                                <label for="status" class="form-label">Unit Name</label>
                                <select name="unit_id" class="form-control">
                                    <option value="" selected disabled>---Select Unit---</option>
                                    @foreach($units as $unit)
                                        <option value="{{$unit->id}}" @selected($unit->id == $product->unit_id)>{{$unit->name}}</option>
                                    @endforeach
                                </select>
                                <p class="text-danger">{{ $errors->has('unit_id') ? $errors->first('unit_id') : '' }}</p>
                            </div>
                            <div class="mb-3">
                                <label for="exampleInputName" class="form-label">Name</label>
                                <input type="text" name="name" value="{{ $product->name }}" class="form-control" id="exampleInputName" placeholder="Enter category name"/>
                                <p class="text-danger">{{ $errors->has('name') ? $errors->first('name') : '' }}</p>
                            </div>
                            <div class="mb-3">
                                <label for="exampleInputCode" class="form-label">Code</label>
                                <input type="text" name="code" class="form-control" value="{{ $product->code }}" id="exampleInputCode"
                                       aria-describedby="emailHelp" placeholder="Enter category name">
                            </div>
                            <div class="mb-3">
                                <label for="exampleInputCode" class="form-label">Stock Amount</label>
                                <input type="number" name="stock_amount" value="{{ $product->stock_amount }}" class="form-control" id="exampleInputCode"
                                       aria-describedby="emailHelp" placeholder="Enter category name">
                            </div>
                            <div class="mb-3">
                                <label for="exampleInputCode" class="form-label">Product Price</label>
                                <div class="input-group">
                                    <input type="number" name="regular_price" value="{{ $product->regular_price }}" class="form-control" placeholder="Enter Regular Price"/>
                                    <input type="number" name="selling_price" value="{{ $product->selling_price }}" class="form-control" placeholder="Enter Selling Price"/>
                                </div>
                            </div>
                            <div class="mb-3">
                                <label for="exampleInputPassword1" class="form-label">Short Description</label>
                                <textarea name="short_description" class="form-control" placeholder="Short Description">{{ $product->short_description }}</textarea>
                            </div>
                            <div class="mb-3">
                                <label for="exampleInputPassword1" class="form-label">Long Description</label>
                                <textarea name="long_description" id="summernote" class="form-control">{{ $product->long_description }}</textarea>
                            </div>
                            <div class="mb-3">
                                <label for="exampleInputPassword1" class="form-label">Meta Title</label>
                                <textarea name="meta_title" class="form-control" placeholder="Meta Title">{{ $product->meta_title }}</textarea>
                            </div>
                            <div class="mb-3">
                                <label for="exampleInputPassword1" class="form-label">Meta Description</label>
                                <textarea name="meta_description" class="form-control" placeholder="Meta Description">{{ $product->meta_description }}</textarea>
                            </div>
                            <div class="mb-3">
                                <label for="image" class="form-label">Image</label>
                                <input type="file" class="form-control" name="image" accept="image/*"/>
                                <img src="{{asset($product->image)}}" alt="" height="100"/>
                                <p class="text-danger">{{ $errors->has('image') ? $errors->first('image') : '' }}</p>
                            </div>
                            <div class="mb-3">
                                <label for="image" class="form-label">Other Image</label>
                                <input type="file" class="form-control" name="other_image[]" multiple accept="image/*"/>
                                @foreach($product->otherImages as $otherImage)
                                    <img src="{{asset($otherImage->image)}}" alt="" height="100"/>
                                @endforeach
                            </div>
                            <div class="mb-3">
                                <label for="status" class="form-label">Featured Status</label>
                                <label> <input type="radio" name="featured_status" {{ $product->featured_status == 1 ? 'checked' : '' }} value="1"/> Featured </label>
                                <label> <input type="radio" name="featured_status" {{ $product->featured_status == 0 ? 'checked' : '' }} value="0"/> Not Featured </label>
                            </div>
                            <div class="mb-3">
                                <label for="status" class="form-label">Status</label>
                                <select name="status" class="form-control">
                                    <option value="" selected disabled>---select status---</option>
                                    <option value="1" @selected($product->status == 1)>Active</option>
                                    <option value="2" @selected($product->status == 2)>InActive</option>
                                </select>
                            </div>
                            <button type="submit" class="btn btn-primary">Update Product Info</button>
                        </form>
                    </div> <!-- end card-body-->
                </div> <!-- end card-->
            </div>
            <!-- end col -->
        </div>
        <!-- end row -->
    </div> <!-- container -->
@endsection
