<!DOCTYPE html>
<html lang="ru">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Личный кабинет — CarQR</title>
<link rel="stylesheet" href="css/style.css">
<style>
.balance-card {
  background: linear-gradient(135deg, rgba(99,102,241,.2), rgba(139,92,246,.15));
  border: 1px solid var(--accent); border-radius: var(--radius); padding: 20px;
}
.themes-grid { display: grid; grid-template-columns: repeat(auto-fill, minmax(130px,1fr)); gap: 12px; }
.theme-card { border: 2px solid var(--border); border-radius: 12px; overflow: hidden; cursor: pointer; transition: all .2s; }
.theme-card:hover { border-color: var(--accent); }
.theme-card.selected { border-color: var(--accent); box-shadow: 0 0 0 3px var(--accent-glow); }
.theme-preview { height: 70px; }
.theme-name { padding: 7px; font-size: 12px; font-weight: 600; text-align: center; background: var(--bg3); }
.theme-price { font-size: 11px; color: var(--muted); text-align: center; padding-bottom: 7px; }
.tp-classic { background: linear-gradient(to bottom, #1a1e28 50%, #252a38 100%); }
.tp-dark    { background: linear-gradient(to bottom, #000 50%, #111 100%); }
.tp-neon    { background: linear-gradient(to bottom, #0a0a1a 50%, #0d1117 100%); border: 1px solid #00ffaa; }
.tp-minimal { background: linear-gradient(to bottom, #f8f9fa 50%, #e9ecef 100%); }
.tp-luxury  { background: linear-gradient(135deg, #1a1408 50%, #2a1f08 100%); }
.qr-wrap {
  display: inline-flex; flex-direction: column; align-items: center;
  background: #fff; padding: 20px; border-radius: 16px; gap: 10px;
}
.qr-wrap p { color: #111; font-size: 12px; font-weight: 600; margin: 0; }
.photos-grid {
  display: grid; grid-template-columns: repeat(auto-fill, minmax(130px,1fr)); gap: 12px; margin-bottom: 14px;
}
.photo-item {
  position: relative; border-radius: 10px; overflow: hidden;
  aspect-ratio: 4/3; background: var(--bg3); border: 1px solid var(--border);
}
.photo-item img { width: 100%; height: 100%; object-fit: cover; display: block; }
.photo-delete {
  position: absolute; top: 5px; right: 5px;
  background: rgba(0,0,0,.65); border: none; border-radius: 50%;
  width: 26px; height: 26px; color: #fff; font-size: 13px;
  cursor: pointer; display: flex; align-items: center; justify-content: center;
  transition: background .2s;
}
.photo-delete:hover { background: var(--danger); }
.contact-toggle { display: flex; gap: 6px; flex-wrap: wrap; }
.toggle-btn {
  flex: 1; padding: 9px 6px; border-radius: 8px; border: 1px solid var(--border);
  background: var(--bg3); color: var(--muted); cursor: pointer;
  font-size: 12px; font-weight: 600; transition: all .2s; text-align: center; min-width: 80px;
}
.toggle-btn.active { border-color: var(--accent); color: var(--accent); background: var(--accent-glow); }
</style>
</head>
<body>

<nav class="navbar">
  <div class="navbar-inner">
    <a href="index.html" class="logo" style="text-decoration:none">
      <svg width="130" height="34" viewBox="0 0 180 48" xmlns="http://www.w3.org/2000/svg">
        <defs><linearGradient id="lg1" x1="0%" y1="0%" x2="100%" y2="100%"><stop offset="0%" style="stop-color:#5b6cff"/><stop offset="100%" style="stop-color:#8b5cf6"/></linearGradient></defs>
        <rect x="0" y="6" width="36" height="36" rx="8" fill="url(#lg1)"/>
        <rect x="6" y="12" width="9" height="9" rx="1.5" fill="white"/>
        <rect x="21" y="12" width="9" height="9" rx="1.5" fill="white"/>
        <rect x="6" y="27" width="9" height="9" rx="1.5" fill="white"/>
        <rect x="21" y="21" width="4" height="4" rx="1" fill="white"/>
        <rect x="27" y="21" width="3" height="4" rx="1" fill="white"/>
        <rect x="21" y="27" width="4" height="4" rx="1" fill="white"/>
        <rect x="27" y="32" width="3" height="4" rx="1" fill="white"/>
        <text x="46" y="32" font-family="'Space Grotesk','Inter',sans-serif" font-size="26" font-weight="700" fill="#e8e9ec">Car</text>
        <text x="94" y="32" font-family="'Space Grotesk','Inter',sans-serif" font-size="26" font-weight="800" fill="url(#lg1)">QR</text>
      </svg>
    </a>
    <div class="nav-links">
      <span id="nav-balance" class="badge badge-accent"></span>
      <a href="dashboard.html" class="active">Кабинет</a>
      <a href="#" onclick="logout()">Выйти</a>
    </div>
  </div>
</nav>

<div class="dash-layout">
  <aside class="sidebar">
    <a href="#overview" class="sidebar-link active" onclick="showTab('overview',this)">
      <svg width="18" height="18" fill="none" stroke="currentColor" stroke-width="2" viewBox="0 0 24 24"><rect x="3" y="3" width="7" height="7" rx="1"/><rect x="14" y="3" width="7" height="7" rx="1"/><rect x="3" y="14" width="7" height="7" rx="1"/><rect x="14" y="14" width="7" height="7" rx="1"/></svg>
      Обзор
    </a>
    <a href="#profile" class="sidebar-link" onclick="showTab('profile',this)">
      <svg width="18" height="18" fill="none" stroke="currentColor" stroke-width="2" viewBox="0 0 24 24"><circle cx="12" cy="8" r="4"/><path d="M4 20c0-4 3.6-7 8-7s8 3 8 7"/></svg>
      Мой профиль
    </a>
    <a href="#qr" class="sidebar-link" onclick="showTab('qr',this)">
      <svg width="18" height="18" fill="none" stroke="currentColor" stroke-width="2" viewBox="0 0 24 24"><rect x="3" y="3" width="5" height="5"/><rect x="16" y="3" width="5" height="5"/><rect x="3" y="16" width="5" height="5"/><path d="M16 16h5v5M16 16v5M21 16v.01"/></svg>
      Мой QR-код
    </a>
    <a href="#theme" class="sidebar-link" onclick="showTab('theme',this)">
      <svg width="18" height="18" fill="none" stroke="currentColor" stroke-width="2" viewBox="0 0 24 24"><circle cx="12" cy="12" r="9"/><path d="M12 3v3M12 18v3M3 12h3M18 12h3"/></svg>
      Тема страницы
    </a>
    <a href="#balance" class="sidebar-link" onclick="showTab('balance',this)">
      <svg width="18" height="18" fill="none" stroke="currentColor" stroke-width="2" viewBox="0 0 24 24"><rect x="2" y="7" width="20" height="14" rx="2"/><path d="M16 7V5a2 2 0 0 0-2-2h-4a2 2 0 0 0-2 2v2"/></svg>
      Баланс
    </a>
    <a href="#history" class="sidebar-link" onclick="showTab('history',this)">
      <svg width="18" height="18" fill="none" stroke="currentColor" stroke-width="2" viewBox="0 0 24 24"><circle cx="12" cy="12" r="9"/><path d="M12 7v5l3 3"/></svg>
      История
    </a>
  </aside>

  <main class="dash-content">
    <div id="loader" class="spinner"></div>

    <!-- OVERVIEW -->
    <div id="tab-overview" class="hidden">
      <h2 style="font-size:24px;margin-bottom:20px">Добро пожаловать, <span id="ov-name"></span>!</h2>
      <div class="grid-3 mb-8">
        <div class="card stat-card">
          <div class="stat-label">Баланс</div>
          <div class="stat-value" id="ov-balance">0</div>
          <div class="stat-sub">сум</div>
        </div>
        <div class="card stat-card">
          <div class="stat-label">QR-код</div>
          <div class="stat-value" id="ov-qr">—</div>
          <div class="stat-sub" id="ov-qr-sub"></div>
        </div>
        <div class="card stat-card">
          <div class="stat-label">Тема</div>
          <div class="stat-value" id="ov-theme" style="font-size:18px">—</div>
        </div>
      </div>
      <div class="card">
        <div class="flex justify-between items-center mb-4">
          <h3>Ваш QR-код</h3>
          <span id="ov-qr-status"></span>
        </div>
        <div id="ov-qr-display"></div>
      </div>
    </div>

    <!-- PROFILE -->
    <div id="tab-profile" class="hidden">
      <h2 style="font-size:24px;margin-bottom:20px">Мой профиль</h2>
      <div class="grid-2">
        <div class="card">
          <h3 style="margin-bottom:16px">Основная информация</h3>
          <div class="form-group">
            <label>Имя</label>
            <input type="text" id="p-name" class="form-control" placeholder="Ваше имя">
          </div>
          <div class="form-group">
            <label>Номер автомобиля</label>
            <input type="text" id="p-plate" class="form-control" placeholder="01A123BB">
          </div>
          <div class="form-group">
            <label>Показывать контакт</label>
            <div class="contact-toggle">
              <div class="toggle-btn" id="tog-tg" onclick="toggleContact('telegram')">📱 Telegram</div>
              <div class="toggle-btn" id="tog-ph" onclick="toggleContact('phone')">📞 Телефон</div>
              <div class="toggle-btn" id="tog-both" onclick="toggleContact('both')">📱📞 Оба</div>
            </div>
          </div>
          <div class="form-group" id="tg-group">
            <label>Telegram (username)</label>
            <input type="text" id="p-telegram" class="form-control" placeholder="@username">
          </div>
          <div class="form-group hidden" id="ph-group">
            <label>Номер телефона</label>
            <input type="text" id="p-phone" class="form-control" placeholder="+998 90 000 00 00">
          </div>
          <button class="btn btn-primary w-full" onclick="saveProfile()">Сохранить профиль</button>
        </div>
        <div class="card">
          <h3 style="margin-bottom:16px">Фотографии автомобиля</h3>
          <div id="photo-locked">
            <div class="alert alert-info">🔒 Загрузка фото стоит <span id="photo-price"></span>. Купите за баланс.</div>
            <button class="btn btn-outline w-full" onclick="buyFeature('add_photo')">Купить возможность</button>
          </div>
          <div id="photo-section" class="hidden">
            <div id="photos-grid" class="photos-grid"></div>
            <label class="btn btn-outline w-full" style="cursor:pointer">
              📷 Добавить фото
              <input type="file" id="photo-file" accept="image/*" style="display:none" onchange="uploadPhoto(this)">
            </label>
            <p class="text-muted" style="font-size:12px;margin-top:8px">Первое фото отображается на публичной странице</p>
          </div>
        </div>
      </div>
    </div>

    <!-- QR -->
    <div id="tab-qr" class="hidden">
      <h2 style="font-size:24px;margin-bottom:20px">Мой QR-код</h2>
      <div class="card">
        <div id="qr-locked" style="text-align:center;padding:20px">
          <div style="font-size:60px;margin-bottom:16px">🔒</div>
          <h3 style="margin-bottom:8px">QR-код не активирован</h3>
          <p class="text-muted" style="margin-bottom:20px">Активируйте QR-код, чтобы другие могли связаться с вами через наклейку на авто.</p>
          <div class="alert alert-info" style="text-align:left;margin-bottom:16px">
            💡 Стоимость активации: <strong id="qr-price-display"></strong>
          </div>
          <button class="btn btn-primary" onclick="activateQR()" id="activate-btn">Активировать QR-код</button>
        </div>
        <div id="qr-active" class="hidden">
          <div class="qr-section">
            <div style="display:flex;justify-content:center">
              <div class="qr-wrap">
                <div id="qr-render-div"></div>
                <p>Сканируйте для перехода к профилю</p>
              </div>
            </div>
            <div style="margin-top:20px;display:flex;gap:12px;justify-content:center;flex-wrap:wrap">
              <button class="btn btn-primary" onclick="downloadQR()">⬇️ Скачать QR</button>
              <a id="qr-link" href="#" target="_blank" class="btn btn-outline">🔗 Открыть страницу</a>
            </div>
            <p class="text-muted" style="margin-top:16px;font-size:13px;text-align:center">Эту страницу видят все, кто отсканирует ваш QR</p>
          </div>
        </div>
      </div>
    </div>

    <!-- THEME -->
    <div id="tab-theme" class="hidden">
      <h2 style="font-size:24px;margin-bottom:20px">Тема страницы</h2>
      <div class="card">
        <p class="text-muted mb-4">Выберите оформление вашей публичной страницы</p>
        <div class="themes-grid" id="themes-grid"></div>
        <div style="margin-top:20px" id="theme-action"></div>
      </div>
    </div>

    <!-- BALANCE -->
    <div id="tab-balance" class="hidden">
      <h2 style="font-size:24px;margin-bottom:20px">Баланс</h2>
      <div class="balance-card mb-8">
        <div style="font-size:13px;color:var(--muted);margin-bottom:4px">Ваш баланс</div>
        <div style="font-size:40px;font-weight:800;font-family:'Space Grotesk',sans-serif" id="bal-display">0</div>
        <div style="color:var(--muted);font-size:13px">сум</div>
      </div>
      <div class="card">
        <h3 style="margin-bottom:16px">Пополнить баланс</h3>
        <p class="text-muted mb-4" style="font-size:14px">Для пополнения свяжитесь с администратором или используйте реквизиты:</p>
        <div class="alert alert-info">
          💳 Карта: <strong>8600 0000 0000 0000</strong><br>
          После оплаты отправьте скриншот администратору.
        </div>
        <div class="divider"></div>
        <h3 style="margin-bottom:12px">Стоимость услуг</h3>
        <div id="prices-list"></div>
      </div>
    </div>

    <!-- HISTORY -->
    <div id="tab-history" class="hidden">
      <h2 style="font-size:24px;margin-bottom:20px">История операций</h2>
      <div class="card">
        <div class="table-wrap">
          <table>
            <thead><tr><th>Дата</th><th>Действие</th><th>Сумма</th></tr></thead>
            <tbody id="history-body"></tbody>
          </table>
        </div>
      </div>
    </div>
  </main>
</div>

<div id="toast-container"></div>

<script src="https://cdn.jsdelivr.net/npm/@supabase/supabase-js@2"></script>
<script src="https://cdn.jsdelivr.net/npm/qrcode@1.5.3/build/qrcode.min.js"></script>
<script>
const { createClient } = supabase;
const sb = createClient(
  'https://adserrowoirtofbzctsx.supabase.co',
  'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6ImFkc2Vycm93b2lydG9mYnpjdHN4Iiwicm9sZSI6ImFub24iLCJpYXQiOjE3ODE4ODQ5MTksImV4cCI6MjA5NzQ2MDkxOX0.5hO2G5lrmxdYAapYphvXfz6PInTCkSfFQTArPwMTOI0'
);

let user = null, profile = null, prices = {}, dbThemes = [], selectedTheme = null;

const THEMES = [
  { id:'classic', name:'Classic', cls:'tp-classic' },
  { id:'dark',    name:'Dark',    cls:'tp-dark'    },
  { id:'neon',    name:'Neon',    cls:'tp-neon'    },
  { id:'minimal', name:'Minimal', cls:'tp-minimal' },
  { id:'luxury',  name:'Luxury',  cls:'tp-luxury'  },
];

const ACTION_LABELS = {
  get_qr:'Активация QR-кода', change_theme:'Смена темы',
  add_photo:'Фото авто', add_phone:'Добавление контакта', topup:'Пополнение баланса'
};

// ===== INIT =====
async function init() {
  const { data: { user: u } } = await sb.auth.getUser();
  if (!u) { window.location.href = 'login.html'; return; }
  user = u;
  const [{ data: p }, { data: s }] = await Promise.all([
    sb.from('profiles').select('*').eq('id', u.id).single(),
    sb.from('settings').select('key,value')
  ]);
  profile = p || { id: u.id, email: u.email, balance: 0, qr_active: false, theme: 'classic' };
  s?.forEach(r => { prices[r.key] = parseInt(r.value); });
  document.getElementById('loader').classList.add('hidden');
  document.getElementById('nav-balance').textContent = (profile.balance||0).toLocaleString('ru-RU') + ' сум';
  showTab('overview', document.querySelector('.sidebar-link'));
}

// ===== TABS =====
function showTab(name, el) {
  document.querySelectorAll('[id^="tab-"]').forEach(t => t.classList.add('hidden'));
  document.querySelectorAll('.sidebar-link').forEach(l => l.classList.remove('active'));
  document.getElementById('tab-' + name).classList.remove('hidden');
  if (el) el.classList.add('active');
  if (name === 'overview') renderOverview();
  if (name === 'profile')  renderProfile();
  if (name === 'qr')       renderQR();
  if (name === 'theme')    renderThemes();
  if (name === 'balance')  renderBalance();
  if (name === 'history')  renderHistory();
}

// ===== OVERVIEW =====
function renderOverview() {
  document.getElementById('ov-name').textContent = profile.full_name || profile.email;
  document.getElementById('ov-balance').textContent = (profile.balance||0).toLocaleString('ru-RU');
  document.getElementById('ov-qr').textContent = profile.qr_active ? '✅' : '❌';
  document.getElementById('ov-qr-sub').textContent = profile.qr_active ? 'Активен' : 'Не активирован';
  document.getElementById('ov-theme').textContent = profile.theme || 'classic';

  const display = document.getElementById('ov-qr-display');
  if (profile.qr_active) {
    document.getElementById('ov-qr-status').innerHTML = '<span class="badge badge-success">Активен</span>';
  display.innerHTML = '<div style="display:flex;justify-content:center"><div style="background:#fff;padding:14px;border-radius:12px;display:inline-block"><div id="ov-qr-div"></div></div></div>';
// Используем API
const url = getProfileUrl();
document.getElementById('ov-qr-div').innerHTML = `<img src="https://api.qrserver.com/v1/create-qr-code/?size=140x140&data=${encodeURIComponent(url)}" alt="QR" style="max-width:100%;">`;
  } else {
    document.getElementById('ov-qr-status').innerHTML = '<span class="badge badge-warn">Не активен</span>';
    display.innerHTML = '<p class="text-muted">QR не активирован. <a href="#" onclick="showTab(\'qr\',null)" style="color:var(--accent)">Активировать →</a></p>';
  }
}

// ===== QR =====
function getProfileUrl() {
  const base = window.location.origin + window.location.pathname.replace('dashboard.html','');
  return base + 'car.html?id=' + user.id;
}

function makeQR(divId, url, size) {
  const container = document.getElementById(divId);
  if (!container) {
    console.warn('Элемент #' + divId + ' не найден');
    return;
  }
  container.innerHTML = '';
  const canvas = document.createElement('canvas');
  canvas.width = size;
  canvas.height = size;
  container.appendChild(canvas);
  QRCode.toCanvas(canvas, url, { width: size, margin: 2 }, function (error) {
    if (error) console.error('Ошибка QR:', error);
    else console.log('QR готов');
  });
}

function renderQR() {
  const qrPrice = prices.get_qr || 10000;
  document.getElementById('qr-price-display').textContent = qrPrice.toLocaleString('ru-RU') + ' сум';
  if (profile.qr_active) {
    document.getElementById('qr-locked').classList.add('hidden');
    document.getElementById('qr-active').classList.remove('hidden');
    const url = getProfileUrl();
    document.getElementById('qr-link').href = url;
    // Небольшая задержка — элемент должен быть видимым перед рендером
    document.getElementById('qr-render-div').innerHTML = `<img src="https://api.qrserver.com/v1/create-qr-code/?size=260x260&data=${encodeURIComponent(url)}" alt="QR" style="max-width:100%;">`;
  } else {
    document.getElementById('qr-locked').classList.remove('hidden');
    document.getElementById('qr-active').classList.add('hidden');
  }
}

async function activateQR() {
  const cost = prices.get_qr || 10000;
  if ((profile.balance||0) < cost) { toast('Недостаточно средств! Пополните баланс.','error'); return; }
  const btn = document.getElementById('activate-btn');
  btn.disabled = true; btn.textContent = 'Активация...';
  const { data, error } = await sb.rpc('activate_qr');
  if (error) { toast(error.message||'Ошибка','error'); btn.disabled=false; btn.textContent='Активировать QR-код'; return; }
  profile.qr_active = data.qr_active;
  profile.balance = data.balance;
  document.getElementById('nav-balance').textContent = (profile.balance||0).toLocaleString('ru-RU') + ' сум';
  toast('QR-код активирован! 🎉','success');
  renderQR();
}

function downloadQR() {
  const img = document.getElementById('qr-render-div')?.querySelector('img');
  if (!img) { toast('QR ещё не готов','error'); return; }
  const a = document.createElement('a');
  a.download = 'carqr-' + (profile.car_plate || user.id.slice(0,8)) + '.png';
  a.href = img.src;
  a.click();
}

// ===== PROFILE =====
function toggleContact(type) {
  profile.contact_type = type;
  document.getElementById('tog-tg').className   = 'toggle-btn' + (type === 'telegram' ? ' active' : '');
  document.getElementById('tog-ph').className   = 'toggle-btn' + (type === 'phone'    ? ' active' : '');
  document.getElementById('tog-both').className = 'toggle-btn' + (type === 'both'     ? ' active' : '');
  const showTg = type === 'telegram' || type === 'both';
  const showPh = type === 'phone'    || type === 'both';
  document.getElementById('tg-group').className = 'form-group' + (showTg ? '' : ' hidden');
  document.getElementById('ph-group').className = 'form-group' + (showPh ? '' : ' hidden');
}

function renderProfile() {
  document.getElementById('p-name').value     = profile.full_name || '';
  document.getElementById('p-plate').value    = profile.car_plate || '';
  document.getElementById('p-telegram').value = profile.telegram  || '';
  document.getElementById('p-phone').value    = profile.phone     || '';
  toggleContact(profile.contact_type || 'telegram');
  if (profile.has_photo) {
    document.getElementById('photo-locked').classList.add('hidden');
    document.getElementById('photo-section').classList.remove('hidden');
    loadPhotos();
  } else {
    document.getElementById('photo-locked').classList.remove('hidden');
    document.getElementById('photo-section').classList.add('hidden');
    document.getElementById('photo-price').textContent = (prices.add_photo||3000).toLocaleString('ru-RU') + ' сум';
  }
}

async function saveProfile() {
  const updates = {
    full_name:    document.getElementById('p-name').value.trim(),
    car_plate:    document.getElementById('p-plate').value.trim().toUpperCase(),
    telegram:     document.getElementById('p-telegram').value.trim(),
    phone:        document.getElementById('p-phone').value.trim(),
    contact_type: profile.contact_type,
  };
  const { error } = await sb.from('profiles').update(updates).eq('id', user.id);
  if (error) { toast('Ошибка: ' + error.message, 'error'); return; }
  Object.assign(profile, updates);
  toast('Профиль сохранён!', 'success');
}

// ===== PHOTOS =====
async function loadPhotos() {
  const grid = document.getElementById('photos-grid');
  grid.innerHTML = '<p class="text-muted" style="font-size:13px">Загрузка...</p>';
  const { data, error } = await sb.from('car_photos').select('*').eq('user_id', user.id).order('created_at');
  if (error) { grid.innerHTML = '<p class="text-muted">Ошибка</p>'; return; }
  if (!data?.length) { grid.innerHTML = '<p class="text-muted" style="font-size:13px">Нет фото. Добавьте первое!</p>'; return; }
  grid.innerHTML = data.map(ph => `
    <div class="photo-item" id="ph-${ph.id}">
      <img src="${esc(ph.url)}" alt="Авто" loading="lazy">
      <button class="photo-delete" onclick="deletePhoto('${ph.id}','${esc(ph.path)}')" title="Удалить">✕</button>
    </div>
  `).join('');
}

async function uploadPhoto(input) {
  const file = input.files[0];
  if (!file) return;
  const ext = file.name.split('.').pop().toLowerCase();
  const path = user.id + '/' + Date.now() + '.' + ext;
  const lbl = input.parentElement;
  lbl.style.opacity = '0.6';
  input.disabled = true;
  const { error: upErr } = await sb.storage.from('car-photos').upload(path, file, { upsert: false });
  if (upErr) { toast('Ошибка загрузки: ' + upErr.message, 'error'); lbl.style.opacity='1'; input.disabled=false; return; }
  const { data: { publicUrl } } = sb.storage.from('car-photos').getPublicUrl(path);
  await sb.from('car_photos').insert({ user_id: user.id, url: publicUrl, path });
  // Первое фото → car_photo_url профиля
  const { count } = await sb.from('car_photos').select('*',{count:'exact',head:true}).eq('user_id', user.id);
  if (!count || count <= 1) {
    await sb.from('profiles').update({ car_photo_url: publicUrl }).eq('id', user.id);
    profile.car_photo_url = publicUrl;
  }
  input.value = ''; lbl.style.opacity='1'; input.disabled=false;
  toast('Фото добавлено!', 'success');
  loadPhotos();
}

async function deletePhoto(photoId, path) {
  if (!confirm('Удалить это фото?')) return;
  await sb.storage.from('car-photos').remove([path]);
  await sb.from('car_photos').delete().eq('id', photoId).eq('user_id', user.id);
  const { data: rem } = await sb.from('car_photos').select('url').eq('user_id', user.id).order('created_at').limit(1);
  const newUrl = rem?.[0]?.url || null;
  await sb.from('profiles').update({ car_photo_url: newUrl }).eq('id', user.id);
  profile.car_photo_url = newUrl;
  toast('Фото удалено', 'success');
  loadPhotos();
}

// ===== THEMES =====
async function renderThemes() {
  const { data } = await sb.from('themes').select('*').order('created_at');
  dbThemes = data || THEMES.map(t => ({ id:t.id, name:t.name }));
  const grid = document.getElementById('themes-grid');
  const themePrice = prices.change_theme || 5000;
  grid.innerHTML = dbThemes.map(t => {
    const cls = THEMES.find(x => x.id === t.id)?.cls || '';
    const st  = t.css_card_bg ? `style="background:${t.css_card_bg};border-color:${t.css_card_border}"` : '';
    return `<div class="theme-card ${t.id===(profile.theme||'classic')?'selected':''}" onclick="selectTheme('${t.id}',this)">
      <div class="theme-preview ${cls}" ${st}></div>
      <div class="theme-name">${esc(t.name)}</div>
      <div class="theme-price">${t.id==='classic'?'Бесплатно':themePrice.toLocaleString('ru-RU')+' сум'}</div>
    </div>`;
  }).join('');
  document.getElementById('theme-action').innerHTML = '<button class="btn btn-primary" onclick="applyTheme()">Применить тему</button>';
}

function selectTheme(id, el) {
  selectedTheme = id;
  document.querySelectorAll('.theme-card').forEach(c => c.classList.remove('selected'));
  el.classList.add('selected');
}

async function applyTheme() {
  const t = selectedTheme || profile.theme;
  const { data, error } = await sb.rpc('change_theme', { p_theme: t });
  if (error) { toast(error.message||'Ошибка','error'); return; }
  profile.balance = data.balance; profile.theme = data.theme;
  document.getElementById('nav-balance').textContent = (profile.balance||0).toLocaleString('ru-RU') + ' сум';
  toast('Тема изменена!','success');
  renderThemes();
}

// ===== BALANCE =====
function renderBalance() {
  document.getElementById('bal-display').textContent = (profile.balance||0).toLocaleString('ru-RU');
  document.getElementById('prices-list').innerHTML = Object.entries(prices).map(([k,v]) => `
    <div class="flex justify-between items-center" style="padding:10px 0;border-bottom:1px solid var(--border)">
      <span style="font-size:14px">${ACTION_LABELS[k]||k}</span>
      <span style="font-weight:600;color:var(--accent)">${parseInt(v).toLocaleString('ru-RU')} сум</span>
    </div>`).join('');
}

// ===== HISTORY =====
async function renderHistory() {
  const { data } = await sb.from('transactions').select('*').eq('user_id',user.id).order('created_at',{ascending:false});
  const tbody = document.getElementById('history-body');
  if (!data?.length) { tbody.innerHTML='<tr><td colspan="3" style="color:var(--muted);text-align:center;padding:24px">Нет операций</td></tr>'; return; }
  tbody.innerHTML = data.map(t => `
    <tr>
      <td style="color:var(--muted)">${new Date(t.created_at).toLocaleString('ru-RU',{day:'2-digit',month:'2-digit',year:'numeric',hour:'2-digit',minute:'2-digit'})}</td>
      <td>${t.note||ACTION_LABELS[t.action]||t.action||'—'}</td>
      <td style="color:${t.amount>0?'var(--success)':'var(--danger)'};font-weight:600">${t.amount>0?'+':''}${(t.amount||0).toLocaleString('ru-RU')} сум</td>
    </tr>`).join('');
}

// ===== FEATURES =====
async function buyFeature(action) {
  const btn = event?.target;
  if (btn?.tagName==='BUTTON') { btn.disabled=true; btn.textContent='Покупка...'; }
  const { data, error } = await sb.rpc('purchase_feature', { p_action: action });
  if (error) {
    toast(error.message||'Ошибка','error');
    if (btn?.tagName==='BUTTON') { btn.disabled=false; btn.textContent='Купить возможность'; }
    return;
  }
  Object.assign(profile, data);
  document.getElementById('nav-balance').textContent = (profile.balance||0).toLocaleString('ru-RU') + ' сум';
  if (action==='add_photo' && profile.has_photo) {
    document.getElementById('photo-locked').classList.add('hidden');
    document.getElementById('photo-section').classList.remove('hidden');
    loadPhotos();
  }
  toast('Функция разблокирована!','success');
}

// ===== UTILS =====
function esc(s) {
  if (!s) return '';
  const d = document.createElement('div'); d.textContent = s; return d.innerHTML;
}
async function logout() { await sb.auth.signOut(); window.location.href='login.html'; }
function toast(msg, type='success') {
  const c = document.getElementById('toast-container');
  const t = document.createElement('div');
  t.className = 'toast ' + type;
  t.textContent = (type==='success'?'✅ ':'❌ ') + msg;
  c.appendChild(t); setTimeout(()=>t.remove(), 3500);
}

init();
</script>
</body>
</html>