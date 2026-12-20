document.addEventListener('DOMContentLoaded', () => {
    document.querySelectorAll('form').forEach((form) => form.addEventListener('submit', () => {
        const button = form.querySelector('button[type="submit"]');
        if (button) { button.disabled = true; button.dataset.originalText = button.textContent; button.textContent = 'Guardando…'; }
    }));

    const playlistForm = document.querySelector('#playlist-form');
    if (!playlistForm) return;
    const dialog = document.querySelector('#playlist-dialog');
    const selected = [];
    const selectedCurtains = [];
    const hidden = document.querySelector('#selected-video-ids');
    const hiddenCurtains = document.querySelector('#selected-curtain-ids');
    const syncSelected = () => {
        hidden.replaceChildren(...selected.map((id) => {
            const input = document.createElement('input');
            input.type = 'hidden'; input.name = 'video_ids[]'; input.value = id;
            return input;
        }));
    };
    const syncCurtains = () => {
        if (!hiddenCurtains) return;
        hiddenCurtains.replaceChildren(...selectedCurtains.map((id) => {
            const input = document.createElement('input');
            input.type = 'hidden'; input.name = 'cortinilla_ids[]'; input.value = id;
            return input;
        }));
    };
    document.querySelectorAll('.playlist-video-choice').forEach((checkbox) => checkbox.addEventListener('change', () => {
        const id = checkbox.dataset.videoId;
        if (checkbox.checked && !selected.includes(id)) selected.push(id);
        if (!checkbox.checked) selected.splice(selected.indexOf(id), 1);
        syncSelected();
    }));
    document.querySelector('#family-filter')?.addEventListener('change', (event) => {
        const family = event.target.value;
        document.querySelectorAll('.playlist-video').forEach((video) => { video.hidden = family !== '' && video.dataset.family !== family; });
    });
    document.querySelectorAll('.playlist-curtain-choice').forEach((checkbox) => checkbox.addEventListener('change', () => {
        const id = checkbox.dataset.curtainId;
        if (checkbox.checked && !selectedCurtains.includes(id)) selectedCurtains.push(id);
        if (!checkbox.checked) selectedCurtains.splice(selectedCurtains.indexOf(id), 1);
        syncCurtains();
    }));
    document.querySelector('#open-playlist-dialog')?.addEventListener('click', () => {
        if (!selected.length) { window.alert('Selecciona al menos un video para la parrilla.'); return; }
        dialog.showModal();
    });
    document.querySelector('#cancel-playlist')?.addEventListener('click', () => dialog.close('cancel'));
    document.querySelector('#accept-playlist')?.addEventListener('click', () => {
        const title = document.querySelector('#playlist-title').value.trim();
        const description = document.querySelector('#playlist-description').value.trim();
        if (!title || !description) { window.alert('El título y la descripción son obligatorios.'); return; }
        document.querySelector('#playlist-title-value').value = title;
        document.querySelector('#playlist-description-value').value = description;
        dialog.close('default');
    });
    dialog?.addEventListener('close', () => { if (dialog.returnValue === 'default') playlistForm.requestSubmit(); });
});
