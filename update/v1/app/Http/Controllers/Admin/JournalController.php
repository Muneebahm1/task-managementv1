<?php

namespace App\Http\Controllers\Admin;

use App\Http\Controllers\Controller;
use App\Models\JournalEntry;
use Illuminate\Http\Request;

class JournalController extends Controller
{
    public function __construct()
    {
        $this->middleware(['auth', 'admin']);
    }

    public function index()
    {
        $entries = JournalEntry::orderBy('id')->get()->groupBy('section');

        return view('admin.journal.update.index', [
            'sections' => JournalEntry::SECTIONS,
            'entries'  => $entries,
        ]);
    }

    public function store(Request $request)
    {
        $validated = $request->validate([
            'section' => 'required|in:' . implode(',', array_keys(JournalEntry::SECTIONS)),
        ]);

        $entry = JournalEntry::create(['section' => $validated['section'], 'content' => '']);

        return response()->json(['id' => $entry->id]);
    }

    public function update(Request $request, JournalEntry $entry)
    {
        $validated = $request->validate([
            'content' => 'nullable|string|max:10000',
        ]);

        $entry->update(['content' => $validated['content'] ?? '']);

        return response()->json(['ok' => true]);
    }

    public function destroy(JournalEntry $entry)
    {
        $entry->delete();

        return response()->json(['ok' => true]);
    }
}
