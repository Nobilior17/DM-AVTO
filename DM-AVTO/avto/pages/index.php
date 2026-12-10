<?php
session_start();

$title       = 'Дневник практики — Автомастерская';
$page_title  = '';
$breadcrumbs = ['Главная' => ''];

if (!empty($_SESSION['user_id'])) {
    $nav_buttons = [
        ['title' => 'Мои записи', 'url' => 'zayvki.php',  'active' => false],
        ['title' => 'Выход',      'url' => 'logout.php',  'active' => false],
    ];
} else {
    $nav_buttons = [
        ['title' => 'Регистрация', 'url' => 'register.php', 'active' => false],
        ['title' => 'Вход',        'url' => 'auth.php',     'active' => false],
    ];
}

require_once __DIR__ . '/../helpers/db.php';
$pdo = db_connect();

$news = $pdo->query("SELECT * FROM news WHERE is_active = 1 ORDER BY published_at DESC LIMIT 3")->fetchAll();

ob_start();
?>

<section class="hero">
    <div class="hero-inner">
        <h2 class="hero-title">Дневник практики в автомастерской</h2>
        <p class="hero-text">
            Информационная система для ведения электронного дневника производственной практики
            студентами в автомастерской. Фиксируйте выполненные работы, часы и получайте обратную связь от мастера.
        </p>

        <!-- СЛАЙДЕР С 3 ФОТОГРАФИЯМИ -->
        <div class="slider" id="mainSlider">
            <div class="slider-track" id="sliderTrack">
                <img src="/DM-AVTO/avto/media/1.jpg" alt="Автомастерская — вид 1" class="slider-image">
                <img src="/DM-AVTO/avto/media/2.jpg" alt="Автомастерская — вид 2" class="slider-image">
                <img src="/DM-AVTO/avto/media/3.jpg" alt="Автомастерская — вид 3" class="slider-image">
            </div>
            <div class="slider-dots" id="sliderDots">
                <span class="dot active" data-slide="0"></span>
                <span class="dot" data-slide="1"></span>
                <span class="dot" data-slide="2"></span>
            </div>
        </div>
    </div>
</section>

<section class="news-section">
    <h2 class="section-title">📰 Новости</h2>
    <div class="news-grid">
        <?php foreach ($news as $item): ?>
            <div class="news-card">
                <h3><?= htmlspecialchars($item['title']) ?></h3>
                <p><?= htmlspecialchars($item['content']) ?></p>
                <small class="text-muted"><?= date('d.m.Y', strtotime($item['published_at'])) ?></small>
            </div>
        <?php endforeach; ?>
    </div>
</section>

<section class="info-section">
    <h2 class="section-title">📋 Как это работает</h2>
    <div class="info-grid">
        <div class="info-card">
            <div class="info-icon">1️⃣</div>
            <h3>Регистрация</h3>
            <p>Создайте аккаунт практиканта, указав ФИО, группу и контактные данные</p>
        </div>
        <div class="info-card">
            <div class="info-icon">2️⃣</div>
            <h3>Ведение дневника</h3>
            <p>Ежедневно фиксируйте выполненные работы, задачи и количество часов</p>
        </div>
        <div class="info-card">
            <div class="info-icon">3️⃣</div>
            <h3>Проверка мастером</h3>
            <p>Мастер-наставник проверяет записи и оставляет обратную связь</p>
        </div>
    </div>
</section>

<?php
$content = ob_get_clean();
require __DIR__ . '/layout.php';