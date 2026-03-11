@extends('admin.master')

@section('body')
<div class="row">
    <div class="col-xxl-3 col-lg-6">
        <div class="card widget-flat">
            <div class="card-body">
                <div class="float-end">
                    <i class="mdi mdi-account-multiple widget-icon bg-primary-subtle text-primary"></i>
                </div>
                <h5 class="text-muted fw-normal mt-0">Customers</h5>
                <h3 class="mt-3 mb-3">{{ number_format($totalUsers) }}</h3>
                <p class="mb-0 text-muted">
                    <span class="text-success me-2"><i class="mdi mdi-arrow-up-bold"></i> Active</span>
                    <span class="text-nowrap">Since last month</span>
                </p>
            </div>
        </div>
    </div>

    <div class="col-xxl-3 col-lg-6">
        <div class="card widget-flat">
            <div class="card-body">
                <div class="float-end">
                    <i class="mdi mdi-cart-plus widget-icon bg-danger-subtle text-danger"></i>
                </div>
                <h5 class="text-muted fw-normal mt-0">Orders</h5>
                <h3 class="mt-3 mb-3">{{ $totalOrders }}</h3>
                <p class="mb-0 text-muted">
                    <span class="text-danger me-2"><i class="mdi mdi-clock-outline"></i> {{ $pendingOrdersCount }}</span>
                    <span class="text-nowrap">Pending orders</span>
                </p>
            </div>
        </div>
    </div>

    <div class="col-xxl-3 col-lg-6">
        <div class="card widget-flat">
            <div class="card-body">
                <div class="float-end">
                    <i class="mdi mdi-currency-usd widget-icon bg-success-subtle text-success"></i>
                </div>
                <h5 class="text-muted fw-normal mt-0">Revenue</h5>
                <h3 class="mt-3 mb-3">{{ number_format($totalRevenue, 2) }} TK</h3>
                <p class="mb-0 text-muted">
                    <span class="text-success me-2"><i class="mdi mdi-arrow-up-bold"></i> 7.00%</span>
                    <span class="text-nowrap">Since last month</span>
                </p>
            </div>
        </div>
    </div>

    <div class="col-xxl-3 col-lg-6">
        <div class="card widget-flat">
            <div class="card-body">
                <div class="float-end">
                    <i class="mdi mdi-tag-multiple widget-icon bg-info-subtle text-info"></i>
                </div>
                <h5 class="text-muted fw-normal mt-0">Total Categories</h5>
                <h3 class="mt-3 mb-3">{{ $totalCategories }}</h3>
                <p class="mb-0 text-muted">
                    <span class="text-info me-2"><i class="mdi mdi-check-circle"></i> Stocked</span>
                    <span class="text-nowrap">In inventory</span>
                </p>
            </div>
        </div>
    </div>
</div>

<div class="row">
    <div class="col-12">
        <div class="card">
            <div class="d-flex card-header justify-content-between align-items-center">
                <h4 class="header-title">Recent Orders</h4>
                <div class="dropdown">
                    <button class="btn btn-sm btn-light dropdown-toggle" data-bs-toggle="dropdown">Export <i class="mdi mdi-download"></i></button>
                </div>
            </div>
            <div class="card-body pt-0">
                <div class="table-responsive">
                    <table class="table table-centered table-nowrap table-hover mb-0">
                        <thead>
                            <tr>
                                <th>Order ID</th>
                                <th>Date</th>
                                <th>Amount</th>
                                <th>Status</th>
                                <th>Payment</th>
                            </tr>
                        </thead>
                        <tbody>
                            @foreach($recentOrders as $order)
                            <tr>
                                <td><span class="fw-bold">#{{ $order->id }}</span></td>
                                <td>{{ $order->order_date }}</td>
                                <td>{{ number_format($order->order_total) }} TK</td>
                                <td>
                                    @if($order->order_status == 'Complete')
                                        <span class="badge bg-success-subtle text-success">Complete</span>
                                    @elseif($order->order_status == 'Processing')
                                        <span class="badge bg-info-subtle text-info">Processing</span>
                                    @elseif($order->order_status == 'Pending')
                                        <span class="badge bg-warning-subtle text-warning">Pending</span>
                                    @else
                                        <span class="badge bg-danger-subtle text-danger">{{ $order->order_status }}</span>
                                    @endif
                                </td>
                                <td>{{ $order->payment_type }}</td>
                            </tr>
                            @endforeach
                        </tbody>
                    </table>
                </div>
            </div>
        </div>
    </div>
</div>
@endsection