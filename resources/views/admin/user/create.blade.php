@extends('admin.master')

@section('title')
    Add User
@endsection

@section('body')
    <!-- Start Content-->
    <div class="container-fluid">

        <div class="row">
            <div class="col-lg-12">
                <div class="card">
                    <div class="card-header">
                        <h4 class=".card-title">Add User Form</h4>
                    </div>
                    <div class="card-body">
                        <p>{{session('message')}}</p>
                        <form action="{{route('user.store')}}" method="POST">
                            @csrf
                            <div class="mb-3">
                                <label class="form-label">Full Name</label>
                                <input type="text" name="name" class="form-control" placeholder="Enter Full name">
                            </div>
                            <div class="mb-3">
                                <label class="form-label">Email Address</label>
                                <input type="email" name="email" class="form-control" placeholder="Enter Email Address">
                            </div>
                            <div class="mb-3">
                                <label class="form-label">Password</label>
                                <input type="password" name="password" class="form-control" placeholder="Enter Password">
                            </div>
                            <div class="mb-3">
                                <label class="form-label">Select Role</label>
                                <select name="role" class="form-control">
                                    <option value="" selected disabled>---Select User Role---</option>
                                    <option value="1">Super Admin</option>
                                    <option value="2">Admin</option>
                                    <option value="3">Executive</option>
                                </select>
                            </div>
                            <button type="submit" class="btn btn-primary">Create New User</button>
                        </form>
                    </div> <!-- end card-body-->
                </div> <!-- end card-->
            </div>
            <!-- end col -->
        </div>
        <!-- end row -->
    </div> <!-- container -->
@endsection
