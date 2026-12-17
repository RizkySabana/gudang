<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    public function up(): void
    {
        Schema::table('barangs', function (Blueprint $table) {
            // Kolom baru id_gudang + foreign key ke tabel gudangs
            $table->foreignId('id_gudang')->after('id_satuan')->constrained('gudangs');
        });
    }

    public function down(): void
    {
        Schema::table('barangs', function (Blueprint $table) {
            $table->dropForeign(['id_gudang']);
            $table->dropColumn('id_gudang');
        });
    }
};  