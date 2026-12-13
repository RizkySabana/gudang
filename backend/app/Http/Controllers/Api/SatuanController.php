<?php

namespace App\Http\Controllers\Api;

use App\Http\Controllers\Controller;
use App\Models\Barang;
use App\Models\Satuan;
use Illuminate\Http\Request;

class SatuanController extends Controller
{
    public function index()
    {
        return response()->json(Satuan::all());
    }

    public function store(Request $request)
    {
        $data = $request->validate([
            'nama_satuan' => 'required|string|max:255',
        ]);

        $satuan = Satuan::create($data);

        return response()->json($satuan, 201);
    }

    public function show($id)
    {
        $satuan = Satuan::find($id);

        if (!$satuan) {
            return response()->json(['message' => 'Satuan tidak ditemukan'], 404);
        }

        return response()->json($satuan);
    }

    public function update(Request $request, $id)
    {
        $satuan = Satuan::find($id);

        if (!$satuan) {
            return response()->json(['message' => 'Satuan tidak ditemukan'], 404);
        }

        $data = $request->validate([
            'nama_satuan' => 'required|string|max:255',
        ]);

        $satuan->update($data);

        return response()->json($satuan);
    }

    public function destroy($id)
    {
        $satuan = Satuan::find($id);

        if (!$satuan) {
            return response()->json(['message' => 'Satuan tidak ditemukan'], 404);
        }

        if (Barang::where('id_satuan', $id)->exists()) {
            return response()->json(['message' => 'Satuan masih dipakai oleh barang'], 409);
        }

        $satuan->delete();

        return response()->json(['message' => 'Satuan berhasil dihapus']);
    }
}