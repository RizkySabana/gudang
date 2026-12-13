<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    public function up(): void
    {
        Schema::create('barangs', function (Blueprint $table) {
            $table->id();
            $table->string('kode_barang')->unique();   // kode harus unik, tidak boleh kembar
            $table->string('nama_barang');

            $table->foreignId('id_kategori')->constrained('kategoris');
            $table->foreignId('id_supplier')->constrained('suppliers');
            $table->foreignId('id_satuan')->constrained('satuans');

            $table->integer('stok')->default(0);       // jumlah stok, default 0
            $table->decimal('harga', 15, 2);           // harga, maksimal 15 digit dengan 2 desimal
            $table->timestamps();
        });
    }

    public function down(): void
    {
        Schema::dropIfExists('barangs');
    }
};