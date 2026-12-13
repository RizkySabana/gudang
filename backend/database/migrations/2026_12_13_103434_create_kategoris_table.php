<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    /**
     * Membuat tabel kategoris.
     */
    public function up(): void
    {
        Schema::create('kategoris', function (Blueprint $table) {
            $table->id();                          // kolom id (primary key, auto increment)
            $table->string('nama_kategori');       // nama kategori barang
            $table->timestamps();                  // kolom created_at dan updated_at
        });
    }

    /**
     * Menghapus tabel kategoris (dipakai saat rollback).
     */
    public function down(): void
    {
        Schema::dropIfExists('kategoris');
    }
};