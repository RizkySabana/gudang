<?php

namespace App\Http\Controllers\Api;

use App\Http\Controllers\Controller;
use App\Models\Barang;
use App\Models\Gudang;
use Illuminate\Http\Request;

class GudangController extends Controller
{
    /**
     * Display a listing of the resource.
     */
    public function index()
    {
        return response()->json(Gudang::all());
    }

    /**
     * Store a newly created resource in storage.
     */
    public function store(Request $request)
    {
        $data = $request->validate([
            'nama_gudang' => 'required|string|max:255',
            'lokasi' => 'required|string',
        ]);

        $gudang = Gudang::create($data);

        return response()->json($gudang, 201);
    }

    /**
     * Display the specified resource.
     */
    public function show(string $id)
    {
        $gudang = Gudang::find($id);

        if (!$gudang) {
            return response()->json(['message' => 'Gudang Tidak Ditemukan'], 404);
        }

        return response()->json($gudang);
    }

    /**
     * Update the specified resource in storage.
     */
    public function update(Request $request, string $id)
    {
        $gudang = Gudang::find($id);

        if (!$gudang) {
            return response()->json(['message' => 'Gudang Tidak Ditemukan'], 404);
        }

        $data = $request->validate([
            'nama_gudang' => 'required|string|max:255',
            'lokasi' => 'required|string',
        ]);

        $gudang->update($data);

        return response()->json($gudang);
    }

    /**
     * Remove the specified resource from storage.
     */
    public function destroy(string $id)
    {
        $gudang = Gudang::find($id);

        if (!$gudang) {
            return response()->json(['message' => 'Gudang Tidak Ditemukan'], 404);
        }

        if (Barang::where('id_gudang', $id)-> exists()) {
            return response()->json(['message' => 'Gudang Masih dipakai oleh barang'], 409);
        }

        $gudang->delete();

        return response()->json(['message' => 'Gudang Berhasil Dihapus']);
    }
}
