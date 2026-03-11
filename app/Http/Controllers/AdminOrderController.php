<?php

namespace App\Http\Controllers;

use PDF;
use App\Models\Order;
use Illuminate\Http\Request;

class AdminOrderController extends Controller
{
    public function index()
    {
        return view('admin.order.index', ['orders' => Order::latest()->get()]);
    }

    public function detail($id)
    {
        return view('admin.order.detail', ['order' => Order::find($id)]);
    }

    public function edit($id)
    {
        return view('admin.order.edit', ['order' => Order::find($id)]);
    }

    public function update(Request $request, $id)
    {

        $order = Order::find($id);
        if ($request->order_status == 'Pending')
        {
            $order->order_status    = $request->order_status;
            $order->delivery_status = $request->order_status;
            $order->payment_status  = $request->order_status;
        }
        elseif ($request->order_status == 'Processing')
        {
            $order->order_status        = $request->order_status;
            $order->delivery_status     = $request->order_status;
            $order->payment_status      = $request->order_status;
            $order->delivery_address    = $request->delivery_address;
            $order->courier_id          = $request->courier_id;
        }
        elseif ($request->order_status == 'Complete')
        {
            $order->order_status        = $request->order_status;
            $order->delivery_status     = $request->order_status;
            $order->payment_status      = $request->order_status;
            $order->payment_amount      = $order->order_total;
            $order->payment_date        = date('Y-m-d');
            $order->payment_timestamp   = strtotime(date('Y-m-d'));
        }
        $order->save();
        return redirect('/order/all')->with('message', 'Order Status info updated successfully.');
    }

    public function invoice($id)
    {
        return view('admin.order.invoice', ['order' => Order::find($id)]);
    }

    public function downloadInvoice($id)
    {
        $pdf = PDF::loadView('admin.order.invoice-pdf', ['order' => Order::find($id)]);
        return $pdf->stream('invoice-0'.$id.'.pdf');
    }

    public function delete($id)
    {
        return $id;
    }
}
