document.addEventListener('DOMContentLoaded', function() {
    function openModal(modalId) {
        const modal = document.getElementById(modalId);
        if (modal) {
            modal.classList.add('active');
            document.body.style.overflow = 'hidden';
        }
    }

    function closeModal(modalId) {
        const modal = document.getElementById(modalId);
        if (modal) {
            modal.classList.remove('active');
            document.body.style.overflow = '';
        }
    }

    window.openModal = openModal;
    window.closeModal = closeModal;

    document.querySelectorAll('.modal').forEach(modal => {
        modal.addEventListener('click', function(e) {
            if (e.target === this) closeModal(this.id);
        });
    });

    document.addEventListener('keydown', function(e) {
        if (e.key === 'Escape') {
            document.querySelectorAll('.modal.active').forEach(modal => {
                closeModal(modal.id);
            });
        }
    });

    document.querySelectorAll('.btn-delete').forEach(btn => {
        btn.addEventListener('click', function(e) {
            if (!confirm('Are you sure you want to delete this item?')) {
                e.preventDefault();
            }
        });
    });

    document.querySelectorAll('[data-edit]').forEach(btn => {
        btn.addEventListener('click', function() {
            const data = JSON.parse(this.dataset.edit);
            const modalId = this.dataset.modal;
            const form = document.querySelector(`#${modalId} form`);
            
            if (form && data) {
                Object.keys(data).forEach(key => {
                    const input = form.querySelector(`[name="${key}"]`);
                    if (input) input.value = data[key];
                });
            }
            
            openModal(modalId);
        });
    });

    const sidebarToggle = document.querySelector('.sidebar-toggle');
    const sidebar = document.querySelector('.admin-sidebar');
    if (sidebarToggle && sidebar) {
        sidebarToggle.addEventListener('click', () => {
            sidebar.classList.toggle('active');
        });
    }

    const seatRowsInput = document.querySelector('input[name="seatRows"]');
    const seatColsInput = document.querySelector('input[name="seatCols"]');
    const totalSeatsDisplay = document.querySelector('#totalSeatsDisplay');
    
    function updateTotalSeats() {
        if (seatRowsInput && seatColsInput && totalSeatsDisplay) {
            const rows = parseInt(seatRowsInput.value) || 0;
            const cols = parseInt(seatColsInput.value) || 0;
            totalSeatsDisplay.textContent = rows * cols;
        }
    }
    
    if (seatRowsInput) seatRowsInput.addEventListener('input', updateTotalSeats);
    if (seatColsInput) seatColsInput.addEventListener('input', updateTotalSeats);

    // Fetch from OMDb API
    const btnFetchOmdb = document.getElementById('btnFetchOmdb');
    if (btnFetchOmdb) {
        btnFetchOmdb.addEventListener('click', function() {
            const titleInput = document.getElementById('omdbTitleInput');
            const feedback = document.getElementById('omdbFeedback');
            const title = titleInput ? titleInput.value.trim() : '';

            if (!title) {
                if (feedback) {
                    feedback.textContent = 'Please enter a movie title first.';
                    feedback.style.color = 'var(--accent-red)';
                }
                return;
            }

            if (feedback) {
                feedback.textContent = 'Fetching movie details from OMDb...';
                feedback.style.color = 'var(--text-secondary)';
            }
            btnFetchOmdb.disabled = true;

            fetch(`${contextPath}/admin/fetch-movie-info?title=${encodeURIComponent(title)}`)
                .then(response => response.json())
                .then(data => {
                    btnFetchOmdb.disabled = false;
                    if (data.success) {
                        if (feedback) {
                            feedback.textContent = 'Autofilled details successfully!';
                            feedback.style.color = 'var(--accent-green)';
                        }
                        
                        const genreSelect = document.getElementById('movieGenreSelect');
                        const languageSelect = document.getElementById('movieLanguageSelect');
                        const durationInput = document.getElementById('movieDurationInput');
                        const posterUrlInput = document.getElementById('moviePosterUrlInput');
                        const descriptionInput = document.getElementById('movieDescriptionInput');

                        if (durationInput) durationInput.value = data.duration;
                        if (posterUrlInput) posterUrlInput.value = data.posterUrl;
                        if (descriptionInput) descriptionInput.value = data.description;

                        function selectOrAddOption(selectEl, value) {
                            if (!selectEl || !value) return;
                            let optionFound = false;
                            for (let i = 0; i < selectEl.options.length; i++) {
                                if (selectEl.options[i].value.toLowerCase() === value.toLowerCase()) {
                                    selectEl.selectedIndex = i;
                                    optionFound = true;
                                    break;
                                }
                            }
                            if (!optionFound) {
                                const newOpt = document.createElement('option');
                                newOpt.value = value;
                                newOpt.textContent = value;
                                selectEl.appendChild(newOpt);
                                selectEl.selectedIndex = selectEl.options.length - 1;
                            }
                        }

                        selectOrAddOption(genreSelect, data.genre);
                        selectOrAddOption(languageSelect, data.language);
                    } else {
                        if (feedback) {
                            feedback.textContent = data.message || 'Failed to fetch details.';
                            feedback.style.color = 'var(--accent-red)';
                        }
                    }
                })
                .catch(error => {
                    btnFetchOmdb.disabled = false;
                    console.error('Error fetching OMDb:', error);
                    if (feedback) {
                        feedback.textContent = 'An error occurred while calling the OMDb service.';
                        feedback.style.color = 'var(--accent-red)';
                    }
                });
        });
    }
});

