<?php

namespace App\Http\Controllers\Api;

use App\Http\Controllers\Controller;
use App\Models\Barang;
use App\Models\Kategori;
use Illuminate\Http\Request;

class KategoriController extends Controller
{
    // READ: ambil semua kategori
    public function index()
    {
        return response()->json(Kategori::all());
    }

    // CREATE: tambah kategori baru
    public function store(Request $request)
    {
        $data = $request->validate([
            'nama_kategori' => 'required|string|max:255',
        ]);

        $kategori = Kategori::create($data);

        return response()->json($kategori, 201);
    }

    // READ: ambil satu kategori berdasarkan id
    public function show($id)
    {
        $kategori = Kategori::find($id);

        if (!$kategori) {
            return response()->json(['message' => 'Kategori tidak ditemukan'], 404);
        }

        return response()->json($kategori);
    }

    // UPDATE: ubah kategori
    public function update(Request $request, $id)
    {
        $kategori = Kategori::find($id);

        if (!$kategori) {
            return response()->json(['message' => 'Kategori tidak ditemukan'], 404);
        }

        $data = $request->validate([
            'nama_kategori' => 'required|string|max:255',
        ]);

        $kategori->update($data);

        return response()->json($kategori);
    }

    // DELETE: hapus kategori
    public function destroy($id)
    {
        $kategori = Kategori::find($id);

        if (!$kategori) {
            return response()->json(['message' => 'Kategori tidak ditemukan'], 404);
        }

        // Cegah penghapusan jika masih dipakai oleh barang
        if (Barang::where('id_kategori', $id)->exists()) {
            return response()->json(['message' => 'Kategori masih dipakai oleh barang'], 409);
        }

        $kategori->delete();

        return response()->json(['message' => 'Kategori berhasil dihapus']);
    }
}