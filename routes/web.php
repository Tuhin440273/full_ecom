<?php


use Illuminate\Support\Facades\Route;
use App\Http\Controllers\WebsiteController;
use App\Http\Controllers\CheckoutController;
use App\Http\Controllers\DashboardController;
use App\Http\Controllers\CategoryController;
use App\Http\Controllers\BrandController;
use App\Http\Controllers\SubCategoryController;
use App\Http\Controllers\UnitController;
use App\Http\Controllers\ProductController;
use App\Http\Controllers\CartController;
use App\Http\Controllers\CustomerAuthController;
use App\Http\Controllers\AdminOrderController;
use App\Http\Controllers\UserController;
use App\Http\Controllers\SslCommerzPaymentController;


Route::get('/', [WebsiteController::class, 'index'])->name('website.home');
Route::get('/all-product', [WebsiteController::class, 'allProduct'])->name('website.all.product');
Route::get('/blog', [WebsiteController::class, 'blog'])->name('website.blog');
Route::get('/about', [WebsiteController::class, 'about'])->name('website.about');
Route::get('/contact', [WebsiteController::class, 'contact'])->name('website.contact');
Route::get('/return-policy', [WebsiteController::class, 'returnPolicy'])->name('website.return.policy');
Route::get('/product-category/{id}', [WebsiteController::class, 'category'])->name('website.category');
Route::get('/product-detail/{id}', [WebsiteController::class, 'product'])->name('website.product');
Route::get('/customer/login', [WebsiteController::class, 'login'])->name('website.login');
Route::post('/customer/login', [CustomerAuthController::class, 'loginCheck'])->name('customer.login');

Route::middleware(['customer'])->group(function () {
    Route::get('/customer/dashboard', [CustomerAuthController::class, 'dashboard'])->name('customer.dashboard');
    Route::get('/customer/profile', [CustomerAuthController::class, 'profile'])->name('customer.profile');
    Route::get('/customer/order', [CustomerAuthController::class, 'order'])->name('customer.order');
    Route::get('/customer/change-password', [CustomerAuthController::class, 'changePassword'])->name('customer.change.password');
    Route::post('/customer/logout', [CustomerAuthController::class, 'logout'])->name('customer.logout');
});



Route::post('/add-to-cart/{id}', [CartController::class, 'addToCart'])->name('cart.add');
Route::get('/show-cart', [CartController::class, 'showCart'])->name('cart.show');
Route::post('/show-update/{rowId}', [CartController::class, 'updateCart'])->name('cart.update');
Route::get('/cart-remove/{rowId}', [CartController::class, 'removeCart'])->name('cart.remove');


Route::get('/checkout-page', [CheckoutController::class, 'index'])->name('checkout.page');
Route::post('/checkout/new-order', [CheckoutController::class, 'newOrder'])->name('checkout.new.order');
Route::get('/checkout/complete-order', [CheckoutController::class, 'completeOrder'])->name('checkout.complete.order');


// SSLCOMMERZ Start
Route::get('/example1', [SslCommerzPaymentController::class, 'exampleEasyCheckout']);
Route::get('/example2', [SslCommerzPaymentController::class, 'exampleHostedCheckout']);

Route::post('/pay', [SslCommerzPaymentController::class, 'index']);
Route::post('/pay-via-ajax', [SslCommerzPaymentController::class, 'payViaAjax']);

Route::post('/success', [SslCommerzPaymentController::class, 'success']);
Route::post('/fail', [SslCommerzPaymentController::class, 'fail']);
Route::post('/cancel', [SslCommerzPaymentController::class, 'cancel']);

Route::post('/ipn', [SslCommerzPaymentController::class, 'ipn']);
//SSLCOMMERZ END


Route::middleware(['auth:sanctum', config('jetstream.auth_session'), 'verified',])->group(function () {

    Route::get('/dashboard',[DashboardController::class, 'index'])->name('dashboard');


    Route::get('/category-add', [CategoryController::class, 'index'])->name('category.add');
    Route::post('/category-store', [CategoryController::class, 'store'])->name('category.store');
    Route::get('/category-manage', [CategoryController::class, 'manage'])->name('category.manage');
    Route::get('/update-home-status/{id}', [CategoryController::class, 'updateHomeStatus'])->name('update.home.status');
    Route::get('/category-edit/{id}', [CategoryController::class, 'edit'])->name('category.edit');
    Route::post('/category-update/{id}', [CategoryController::class, 'update'])->name('category.update');
    Route::post('/category-delete/{id}', [CategoryController::class, 'delete'])->name('category.delete');

    Route::get('/brand', [BrandController::class, 'index'])->name('brand.index');
    Route::get('/brand/create', [BrandController::class, 'create'])->name('brand.create');
    Route::post('/brand/store', [BrandController::class, 'store'])->name('brand.store');
    Route::get('/brand/edit/{id}', [BrandController::class, 'edit'])->name('brand.edit');
    Route::post('/brand/update', [BrandController::class, 'update'])->name('brand.update');
    Route::get('/brand/delete/{id}', [BrandController::class, 'delete'])->name('brand.delete');

    Route::get('/sub-category', [SubCategoryController::class, 'index'])->name('sub.category.index');
    Route::get('/sub-category/create', [SubCategoryController::class, 'create'])->name('sub.category.create');
    Route::post('/sub-category/store', [SubCategoryController::class, 'store'])->name('sub.category.store');
    Route::get('/sub-category/edit/{id}', [SubCategoryController::class, 'edit'])->name('sub.category.edit');
    Route::post('/sub-category/update/{id}', [SubCategoryController::class, 'update'])->name('sub.category.update');
    Route::get('/sub-category/delete/{id}', [SubCategoryController::class, 'delete'])->name('sub.category.delete');

    Route::get('/unit', [UnitController::class, 'index'])->name('unit.index');
    Route::get('/unit/create', [UnitController::class, 'create'])->name('unit.create');
    Route::post('/unit/store', [UnitController::class, 'store'])->name('unit.store');
    Route::get('/unit/edit/{id}', [UnitController::class, 'edit'])->name('unit.edit');
    Route::post('/unit/update', [UnitController::class, 'update'])->name('unit.update');
    Route::get('/unit/delete/{id}', [UnitController::class, 'delete'])->name('unit.delete');

    Route::get('/product', [ProductController::class, 'index'])->name('product.index');
    Route::get('/product/create', [ProductController::class, 'create'])->name('product.create');
    Route::get('/get-sub-category-by-category-id', [ProductController::class, 'getSubCategory'])->name('get-sub-category-by-category-id');
    Route::post('/product/store', [ProductController::class, 'store'])->name('product.store');
    Route::get('/product/detail/{id}', [ProductController::class, 'detail'])->name('product.detail');
    Route::get('/product/edit/{id}', [ProductController::class, 'edit'])->name('product.edit');
    Route::post('/product/update/{id}', [ProductController::class, 'update'])->name('product.update');
    Route::post('/product/delete/{id}', [ProductController::class, 'delete'])->name('product.delete');

    Route::get('/order/all', [AdminOrderController::class, 'index'])->name('order.all');
    Route::get('/order/detail/{id}', [AdminOrderController::class, 'detail'])->name('order.detail');
    Route::get('/order/edit/{id}', [AdminOrderController::class, 'edit'])->name('order.edit');
    Route::post('/order/update/{id}', [AdminOrderController::class, 'update'])->name('order.update');
    Route::get('/order/invoice/{id}', [AdminOrderController::class, 'invoice'])->name('order.invoice');
    Route::get('/order/invoice/download/{id}', [AdminOrderController::class, 'downloadInvoice'])->name('order.invoice.download');
    Route::get('/order/delete/{id}', [AdminOrderController::class, 'delete'])->name('order.delete');

    Route::get('/user', [UserController::class, 'index'])->name('user.index');
    Route::get('/user/create', [UserController::class, 'create'])->name('user.create')->middleware('super_admin');
    Route::post('/user/store', [UserController::class, 'store'])->name('user.store');
    Route::get('/user/edit/{id}', [UserController::class, 'edit'])->name('user.edit');
    Route::post('/user/update', [UserController::class, 'update'])->name('user.update');
    Route::get('/user/delete/{id}', [UserController::class, 'delete'])->name('user.delete');
});
