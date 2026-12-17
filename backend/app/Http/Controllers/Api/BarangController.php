<?php

namespace App\Http\Controllers\Api;

use App\Http\Controllers\Controller;
use App\Models\Barang;
use Illuminate\Http\Request;

class BarangController extends Controller
{
    // READ: ambil semua barang beserta kategori, supplier, dan satuannya
    public function index()
    {
        $barangs = Barang::with(['kategori', 'supplier', 'satuan', 'gudang'])->get();

        return response()->json($barangs);
    }

    // CREATE: tambah barang baru
    public function store(Request $request)
    {
        $data = $request->validate([
            'kode_barang' => 'required|string|max:255|unique:barangs,kode_barang',
            'nama_barang' => 'required|string|max:255',
            'id_kategori' => 'required|exists:kategoris,id',
            'id_supplier' => 'required|exists:suppliers,id',
            'id_satuan'   => 'required|exists:satuans,id',
            'id_gudang'   => 'required|exists:gudangs,id',
            'stok'        => 'required|integer|min:0',
            'harga'       => 'required|numeric|min:0',
        ]);

        $barang = Barang::create($data);

        return response()->json($barang, 201);
    }

    // READ: ambil satu barang
    public function show($id)
    {
        $barang = Barang::with(['kategori', 'supplier', 'satuan', 'gudang'])->find($id);

        if (!$barang) {
            return response()->json(['message' => 'Barang tidak ditemukan'], 404);
        }

        return response()->json($barang);
    }

    // UPDATE: ubah barang
    public function update(Request $request, $id)
    {
        $barang = Barang::find($id);

        if (!$barang) {
            return response()->json(['message' => 'Barang tidak ditemukan'], 404);
        }

        $data = $request->validate([
            // unique diabaikan untuk barang ini sendiri agar kode lama tetap boleh dipakai
            'kode_barang' => 'required|string|max:255|unique:barangs,kode_barang,' . $id,
            'nama_barang' => 'required|string|max:255',
            'id_kategori' => 'required|exists:kategoris,id',
            'id_supplier' => 'required|exists:suppliers,id',
            'id_satuan'   => 'required|exists:satuans,id',
            'id_gudang'   => 'required|exists:gudangs,id',
            'stok'        => 'required|integer|min:0',
            'harga'       => 'required|numeric|min:0',
        ]);

        $barang->update($data);

        return response()->json($barang);
    }

    // DELETE: hapus barang
    public function destroy($id)
    {
        $barang = Barang::find($id);

        if (!$barang) {
            return response()->json(['message' => 'Barang tidak ditemukan'], 404);
        }

        $barang->delete();

        return response()->json(['message' => 'Barang berhasil dihapus']);
    }
}