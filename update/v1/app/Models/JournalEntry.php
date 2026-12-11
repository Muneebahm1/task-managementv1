<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

class JournalEntry extends Model
{
    public const SECTIONS = [
        'medical' => 'Medical Journal',
        'general' => 'Engineering Journal',
        'other'   => 'Other Journal',
    ];

    protected $fillable = ['section', 'content'];
}
