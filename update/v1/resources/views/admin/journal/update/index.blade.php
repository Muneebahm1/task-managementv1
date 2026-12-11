@extends('layouts.app')
@section('title', 'Journal Update')

@push('styles')
<style>
    .journal-col { background: #fff; border-radius: 14px; box-shadow: 0 6px 18px rgba(9,30,66,.08); overflow: hidden; display: flex; flex-direction: column; min-height: 300px; }
    .journal-head { padding: 14px 16px; color: #fff; font-weight: 700; font-size: 16px; display: flex; align-items: center; gap: 8px; }
    .journal-head.medical { background: linear-gradient(135deg, #00B8D9, #0065FF); }
    .journal-head.general { background: linear-gradient(135deg, #36B37E, #00875A); }
    .journal-head.other   { background: linear-gradient(135deg, #8777D9, #5E4DB2); }
    .journal-body { padding: 12px; flex: 1; display: flex; flex-direction: column; gap: 12px; }
    .journal-box { background: #fff; border: 1px solid #DFE1E6; border-left: 4px solid #0065FF; border-radius: 8px; overflow: hidden; transition: box-shadow .2s; }
    .journal-col[data-section="general"] .journal-box { border-left-color: #00875A; }
    .journal-col[data-section="other"] .journal-box { border-left-color: #5E4DB2; }
    .journal-box:focus-within { box-shadow: 0 4px 12px rgba(9,30,66,.15); }
    .journal-box textarea { width: 100%; min-height: 90px; border: 0; padding: 10px 12px; resize: vertical; outline: none; font-size: 14px; background: transparent; }
    .journal-box .box-footer { display: flex; flex-wrap: wrap; align-items: center; gap: 8px; padding: 6px 8px 6px 12px; background: #F4F5F7; border-top: 1px solid #EBECF0; font-size: 12px; color: #6B778C; }
    .journal-box .box-status-text { min-width: 0; }
    @media (max-width: 575.98px) {
        .journal-head { font-size: 15px; padding: 12px 14px; }
        .journal-body { padding: 10px; }
        .journal-box textarea { min-height: 110px; font-size: 16px; }
        .journal-box .box-footer .btn { min-height: 36px; padding: 6px 14px; }
        .journal-box .remove-box { width: 36px; height: 36px; }
        .add-box { width: 52px; height: 52px; }
    }
    .journal-box .box-status-dot { width: 7px; height: 7px; border-radius: 50%; background: #B3BAC5; }
    .journal-box .box-status-text { margin-right: auto; }
    .journal-box.is-saving .box-status-dot { background: #FFAB00; }
    .journal-box.is-saved  .box-status-dot { background: #36B37E; }
    .journal-box.is-error  .box-status-dot { background: #FF5630; }
    .journal-box .remove-box { border: 0; background: transparent; color: #6B778C; width: 28px; height: 28px; border-radius: 6px; line-height: 1; }
    .journal-box .remove-box:hover { background: #FFEBE6; color: #DE350B; }
    .journal-foot { padding: 0 12px 12px; }
    .add-box { width: 44px; height: 44px; border-radius: 50%; display: flex; align-items: center; justify-content: center; margin: 0 auto; font-size: 20px; border: 2px dashed #0065FF; background: #fff; color: #0065FF; transition: all .2s; }
    .add-box:hover { background: #0065FF; color: #fff; border-style: solid; }
</style>
@endpush

@section('content')
<div class="page-header">
    <div>
        <h1 class="page-title">Journal Update</h1>
        <p class="page-subtitle">Administration • Journal</p>
    </div>
</div>

<div class="row g-3">
    @foreach($sections as $key => $label)
    <div class="col-12 col-md-6 col-xl-4 mb-3">
        <div class="journal-col" data-section="{{ $key }}">
            <div class="journal-head {{ $key }}">
                <i class="bi bi-journal-text"></i> {{ $label }}
            </div>

            <div class="journal-body journal-boxes">
                @foreach($entries->get($key, collect()) as $entry)
                <div class="journal-box is-saved" data-id="{{ $entry->id }}">
                    <textarea placeholder="Write here...">{{ $entry->content }}</textarea>
                    <div class="box-footer">
                        <span class="box-status-dot"></span>
                        <span class="box-status-text">Saved</span>
                        <button type="button" class="btn btn-sm btn-primary save-box">Save</button>
                        <button type="button" class="remove-box" title="Remove box" aria-label="Remove box"><i class="bi bi-x-lg"></i></button>
                    </div>
                </div>
                @endforeach
            </div>

            <div class="journal-foot">
                <button type="button" class="add-box" title="Add box" aria-label="Add box">
                    <i class="bi bi-plus-lg"></i>
                </button>
            </div>
        </div>
    </div>
    @endforeach
</div>
@endsection

@push('scripts')
<script>
(function () {
    const storeUrl = @json(route('admin.journal.store'));
    const entriesUrl = @json(url('admin/journal/entries'));

    function boxTemplate(id) {
        return `<div class="journal-box" data-id="${id}">
            <textarea placeholder="Write here..."></textarea>
            <div class="box-footer">
                <span class="box-status-dot"></span>
                <span class="box-status-text">Not saved yet</span>
                <button type="button" class="btn btn-sm btn-primary save-box">Save</button>
                <button type="button" class="remove-box" title="Remove box" aria-label="Remove box"><i class="bi bi-x-lg"></i></button>
            </div>
        </div>`;
    }

    function setStatus(box, state, text) {
        box.removeClass('is-saving is-saved is-error').addClass('is-' + state);
        box.find('.box-status-text').text(text);
    }

    $(document).on('click', '.add-box', function () {
        const col = $(this).closest('.journal-col');
        const btn = $(this).prop('disabled', true);
        $.post(storeUrl, { section: col.data('section') }, function (res) {
            col.find('.journal-boxes').append(boxTemplate(res.id));
            col.find('.journal-box').last().find('textarea').focus();
        }).fail(function () {
            alert('Could not add box.');
        }).always(function () {
            btn.prop('disabled', false);
        });
    });

    // Any edit after a save turns the dot yellow until the box is saved again
    $(document).on('input', '.journal-box textarea', function () {
        const box = $(this).closest('.journal-box');
        if (!box.hasClass('is-saving')) setStatus(box, 'saving', 'Unsaved changes');
    });

    $(document).on('click', '.save-box', function () {
        const box = $(this).closest('.journal-box');
        setStatus(box, 'saving', 'Saving...');
        $.ajax({
            url: entriesUrl + '/' + box.data('id'),
            method: 'PUT',
            data: { content: box.find('textarea').val() },
            success: function () {
                const time = new Date().toLocaleTimeString([], { hour: '2-digit', minute: '2-digit' });
                setStatus(box, 'saved', 'Saved at ' + time);
            },
            error: function () { setStatus(box, 'error', 'Save failed'); }
        });
    });

    $(document).on('click', '.remove-box', function () {
        const box = $(this).closest('.journal-box');
        if (!box.data('id')) { box.remove(); return; }
        if (!confirm('Remove this box?')) return;
        $.ajax({
            url: entriesUrl + '/' + box.data('id'),
            method: 'DELETE',
            success: function () { box.remove(); },
            error: function () { setStatus(box, 'error', 'Could not remove'); }
        });
    });
})();
</script>
@endpush
