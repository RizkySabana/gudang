<?php

use App\Http\Controllers\Api\BarangController;
use App\Http\Controllers\Api\KategoriController;
use App\Http\Controllers\Api\SatuanController;
use App\Http\Controllers\Api\SupplierController;
use Illuminate\Support\Facades\Route;

Route::apiResource('kategoris', KategoriController::class);
Route::apiResource('suppliers', SupplierController::class);
Route::apiResource('satuans', SatuanController::class);
Route::apiResource('barangs', BarangController::class); 