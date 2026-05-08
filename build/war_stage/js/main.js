/**
 * main.js - Update Manager System
 * JavaScript for progress bars, animations, form validation, and UI interactions.
 */

/* ============================================================
   DOWNLOAD PROGRESS SIMULATION
   ============================================================ */
function startDownload(updateId, fileName, fileSize) {
    var progressSection = document.getElementById('progressSection');
    var progressFill    = document.getElementById('progressFill');
    var progressPercent = document.getElementById('progressPercent');
    var progressStatus  = document.getElementById('progressStatus');
    var downloadBtn     = document.getElementById('downloadBtn');
    var downloadForm    = document.getElementById('downloadForm');

    if (!progressSection) return;

    progressSection.classList.remove('hidden');
    if (downloadBtn) downloadBtn.disabled = true;

    var percent = 0;
    var statuses = [
        'Connecting to update server...',
        'Verifying update package...',
        'Downloading ' + fileName + '...',
        'Downloading ' + fileName + '...',
        'Verifying file integrity...',
        'Download complete!'
    ];

    var interval = setInterval(function () {
        var increment = Math.floor(Math.random() * 8) + 3;
        percent = Math.min(percent + increment, 100);

        progressFill.style.width    = percent + '%';
        progressPercent.textContent = percent + '%';

        var statusIndex = Math.floor(percent / 20);
        if (progressStatus && statuses[statusIndex]) {
            progressStatus.textContent = statuses[statusIndex];
        }

        if (percent >= 100) {
            clearInterval(interval);
            progressStatus.textContent = '✔ Download complete! (' + fileSize + ')';
            progressStatus.style.color = '#16a34a';

            setTimeout(function () {
                var installSection = document.getElementById('installSection');
                if (installSection) {
                    installSection.classList.remove('hidden');
                    installSection.scrollIntoView({ behavior: 'smooth' });
                }
                if (downloadForm) downloadForm.submit();
            }, 800);
        }
    }, 120);
}

/* ============================================================
   INSTALL PROGRESS SIMULATION
   ============================================================ */
function startInstall(updateId) {
    var installBtn      = document.getElementById('installBtn');
    var installProgress = document.getElementById('installProgress');
    var installFill     = document.getElementById('installFill');
    var installPercent  = document.getElementById('installPercent');
    var installStatus   = document.getElementById('installStatus');
    var installForm     = document.getElementById('installForm');

    if (!installProgress) return;

    if (installBtn) installBtn.disabled = true;
    installProgress.classList.remove('hidden');

    var steps = [
        { pct: 10,  msg: 'Preparing installation environment...' },
        { pct: 25,  msg: 'Extracting update package...' },
        { pct: 45,  msg: 'Backing up current version...' },
        { pct: 65,  msg: 'Applying update files...' },
        { pct: 80,  msg: 'Updating configuration...' },
        { pct: 92,  msg: 'Running post-install checks...' },
        { pct: 100, msg: '✔ Installation complete!' }
    ];

    var stepIndex = 0;
    updateStepIndicator(0, 'active');

    var interval = setInterval(function () {
        if (stepIndex >= steps.length) { clearInterval(interval); return; }

        var step = steps[stepIndex];
        installFill.style.width    = step.pct + '%';
        installPercent.textContent = step.pct + '%';
        if (installStatus) installStatus.textContent = step.msg;

        if (stepIndex < 3) updateStepIndicator(stepIndex, 'done');
        if (stepIndex + 1 < 3) updateStepIndicator(stepIndex + 1, 'active');

        stepIndex++;

        if (step.pct >= 100) {
            clearInterval(interval);
            if (installStatus) installStatus.style.color = '#16a34a';
            updateStepIndicator(0, 'done');
            updateStepIndicator(1, 'done');
            updateStepIndicator(2, 'done');
            setTimeout(function () { if (installForm) installForm.submit(); }, 1000);
        }
    }, 400);
}

function updateStepIndicator(index, state) {
    var indicators = document.querySelectorAll('.step-indicator');
    if (indicators[index]) {
        indicators[index].className = 'step-indicator ' + state;
        if (state === 'done') indicators[index].textContent = '✔';
    }
}

/* ============================================================
   FORM VALIDATION
   ============================================================ */
function validateLoginForm() {
    clearErrors();
    var username = document.getElementById('username');
    var password = document.getElementById('password');
    var valid = true;
    if (!username.value.trim()) { showError(username, 'Username is required.'); valid = false; }
    if (!password.value.trim()) { showError(password, 'Password is required.'); valid = false; }
    return valid;
}

function validateRegisterForm() {
    clearErrors();
    var fullname = document.getElementById('fullname');
    var email    = document.getElementById('email');
    var username = document.getElementById('username');
    var password = document.getElementById('password');
    var confirm  = document.getElementById('confirmPassword');
    var valid = true;
    if (!fullname.value.trim()) { showError(fullname, 'Full name is required.'); valid = false; }
    if (!email.value.trim())    { showError(email, 'Email is required.'); valid = false; }
    else if (!/^[^\s@]+@[^\s@]+\.[^\s@]+$/.test(email.value)) { showError(email, 'Enter a valid email.'); valid = false; }
    if (!username.value.trim()) { showError(username, 'Username is required.'); valid = false; }
    if (!password.value.trim()) { showError(password, 'Password is required.'); valid = false; }
    else if (password.value.length < 6) { showError(password, 'Minimum 6 characters.'); valid = false; }
    if (password.value !== confirm.value) { showError(confirm, 'Passwords do not match.'); valid = false; }
    return valid;
}

function validateUpdateForm() {
    clearErrors();
    var version    = document.getElementById('version');
    var updateName = document.getElementById('updateName');
    var valid = true;
    if (!version.value.trim())    { showError(version,    'Version is required.'); valid = false; }
    if (!updateName.value.trim()) { showError(updateName, 'Update name is required.'); valid = false; }
    return valid;
}

function showError(input, message) {
    input.style.borderColor = '#dc2626';
    var err = document.createElement('span');
    err.className   = 'field-error';
    err.textContent = message;
    err.style.cssText = 'color:#dc2626;font-size:12px;display:block;margin-top:4px;';
    input.parentNode.appendChild(err);
}

function clearErrors() {
    document.querySelectorAll('.field-error').forEach(function(e){ e.remove(); });
    document.querySelectorAll('.form-control').forEach(function(e){ e.style.borderColor = ''; });
}

/* ============================================================
   CONFIRM DELETE
   ============================================================ */
function confirmDelete(updateId, updateName) {
    if (confirm('Delete "' + updateName + '"?\nThis action cannot be undone.')) {
        window.location.href = 'admin?action=delete&id=' + updateId;
    }
}

/* ============================================================
   EDIT MODAL - Populate form fields
   ============================================================ */
function populateEditForm(id, version, name, desc, date, size, type, status) {
    document.getElementById('editUpdateId').value    = id;
    document.getElementById('editVersion').value     = version;
    document.getElementById('editUpdateName').value  = name;
    document.getElementById('editDescription').value = desc;
    document.getElementById('editReleaseDate').value = date;
    document.getElementById('editFileSize').value    = size;
    document.getElementById('editUpdateType').value  = type;
    document.getElementById('editStatus').value      = status;

    var modal = document.getElementById('editModal');
    if (modal) modal.style.display = 'flex';
}

function closeEditModal() {
    var modal = document.getElementById('editModal');
    if (modal) modal.style.display = 'none';
}

/* ============================================================
   AUTO-DISMISS ALERTS after 5 seconds
   ============================================================ */
document.addEventListener('DOMContentLoaded', function () {
    document.querySelectorAll('.alert').forEach(function (alert) {
        setTimeout(function () {
            alert.style.transition = 'opacity 0.5s ease';
            alert.style.opacity    = '0';
            setTimeout(function () { alert.remove(); }, 500);
        }, 5000);
    });

    // Mobile sidebar toggle
    var toggleBtn = document.getElementById('sidebarToggle');
    var sidebar   = document.querySelector('.sidebar');
    if (toggleBtn && sidebar) {
        toggleBtn.addEventListener('click', function () {
            sidebar.classList.toggle('open');
        });
    }
});

/* ============================================================
   TABLE SEARCH FILTER
   ============================================================ */
function filterTable(inputId, tableId) {
    var filter = document.getElementById(inputId).value.toLowerCase();
    document.querySelectorAll('#' + tableId + ' tbody tr').forEach(function (row) {
        row.style.display = row.textContent.toLowerCase().includes(filter) ? '' : 'none';
    });
}
