<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

class Barang extends Model
{
    protected $fillable = [
        'kode_barang',
        'nama_barang',
        'id_kategori',
        'id_supplier',
        'id_satuan',
        'id_gudang',
        'stok',
        'harga',
    ];

    // Relasi: satu barang punya satu kategori
    public function kategori()
    {
        return $this->belongsTo(Kategori::class, 'id_kategori');
    }

    // Relasi: satu barang punya satu supplier
    public function supplier()
    {
        return $this->belongsTo(Supplier::class, 'id_supplier');
    }

    // Relasi: satu barang punya satu satuan
    public function satuan()
    {
        return $this->belongsTo(Satuan::class, 'id_satuan');
    }

    public function gudang()
    {
        return $this->belongsTo(Gudang::class, 'id_gudang');
    }
}