<?php
session_start();
error_reporting(E_ALL);
ini_set('display_errors', 1);

if (!isset($_SESSION['user_id']) || $_SESSION['role_id'] !== 2) {
    header('Location: auth.php');
    exit;
}
require_once __DIR__ . '/../helpers/db.php';
$pdo = db_connect();

$successMsg = '';
$errorMsg   = '';

if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    // Смена статуса
    if (isset($_POST['request_id']) && isset($_POST['status_id'])) {
        $requestId = (int)$_POST['request_id'];
        $statusId  = (int)$_POST['status_id'];
        if ($requestId > 0 && $statusId > 0) {
            $pdo->prepare("UPDATE zayvka SET status_id = :status_id WHERE id_zayavki = :id")
                ->execute([':status_id' => $statusId, ':id' => $requestId]);
            $successMsg = "Статус записи №{$requestId} изменён.";
        }
    }
    // Удаление отзыва
    elseif (isset($_POST['delete_review'])) {
        $reviewId = (int)$_POST['delete_review'];
        $pdo->prepare("DELETE FROM otziv WHERE id_otziv = :id")->execute([':id' => $reviewId]);
        $pdo->prepare("UPDATE zayvka SET otziv_id = NULL WHERE otziv_id = :id")->execute([':id' => $reviewId]);
        $successMsg = "Отзыв удалён.";
    }
}

// Статистика
$totalRecords = (int)$pdo->query("SELECT COUNT(*) AS cnt FROM zayvka")->fetch()['cnt'];
$totalReviews = (int)$pdo->query("SELECT COUNT(*) AS cnt FROM otziv")->fetch()['cnt'];
$pendingCount = (int)$pdo->query("SELECT COUNT(*) AS cnt FROM zayvka WHERE status_id = 3")->fetch()['cnt'];

// Отзывы
$reviews = $pdo->query("SELECT ot.*, z.id_zayavki, u.fio AS user_fio, zad.zadanie AS zadanie_name
                        FROM otziv ot
                        JOIN zayvka z ON ot.id_otziv = z.otziv_id
                        JOIN users u ON z.polzovatelya_id = u.id_user
                        LEFT JOIN zadania zad ON z.zadaniya_id = zad.id_zadaniya
                        ORDER BY ot.id_otziv DESC")->fetchAll();

// Записи на проверку
$pendingRecords = $pdo->query("SELECT z.*, u.fio AS user_fio, zad.zadanie AS zadanie_name, s.status AS status_name, s.id_statusi
                               FROM zayvka z
                               JOIN users u ON z.polzovatelya_id = u.id_user
                               LEFT JOIN zadania zad ON z.zadaniya_id = zad.id_zadaniya
                               LEFT JOIN statusi s ON z.status_id = s.id_statusi
                               ORDER BY z.id_zayavki DESC LIMIT 20")->fetchAll();

$statusi = $pdo->query('SELECT id_statusi, status FROM statusi ORDER BY id_statusi')->fetchAll();

$title       = 'АвтоТехЦентр — Панель мастера';
$page_title  = 'Панель мастера-наставника';
$breadcrumbs = ['Главная' => 'index.php', 'Админ-панель' => ''];
$nav_buttons = [
    ['title' => 'Главная', 'url' => 'index.php',  'active' => false],
    ['title' => 'Выход',   'url' => 'logout.php', 'active' => false],
];

ob_start();
?>
<section class="admin-page">

    <?php if ($successMsg): ?><div class="success-message">✅ <?= $successMsg ?></div><?php endif; ?>
    <?php if ($errorMsg): ?><div class="error-message">❌ <?= htmlspecialchars($errorMsg) ?></div><?php endif; ?>

    <!-- Статистика -->
    <div class="admin-info">
        <p>Мастер-наставник: <strong><?= htmlspecialchars($_SESSION['user_fio']) ?></strong></p>
        <div class="stats-grid">
            <div class="stat-card"><span class="stat-num"><?= $totalRecords ?></span><span class="stat-label">📋 Всего записей</span></div>
            <div class="stat-card"><span class="stat-num"><?= $totalReviews ?></span><span class="stat-label">⭐ Отзывов</span></div>
            <div class="stat-card"><span class="stat-num"><?= $pendingCount ?></span><span class="stat-label">⏳ На проверке</span></div>
        </div>
    </div>

    <!-- Отзывы -->
    <div class="admin-section">
        <h3>⭐ Отзывы практикантов (<?= $totalReviews ?>)</h3>
        <?php if (empty($reviews)): ?>
            <p class="text-muted">Отзывов пока нет</p>
        <?php else: ?>
            <div class="admin-table-wrapper">
                <table class="admin-table">
                    <thead>
                        <tr><th>Дата</th><th>Практикант</th><th>Задание</th><th>Оценка</th><th>Комментарий</th><th>Действие</th></tr>
                    </thead>
                    <tbody>
                        <?php foreach ($reviews as $rev): ?>
                            <tr>
                                <td><?= date('d.m.Y') ?></td>
                                <td><?= htmlspecialchars($rev['user_fio']) ?></td>
                                <td><?= htmlspecialchars($rev['zadanie_name'] ?? '—') ?></td>
                                <td>
                                    <div class="review-stars">
                                        <?php for ($i = 1; $i <= 5; $i++): ?>
                                            <span class="star <?= $i <= (int)$rev['zvezda'] ? 'filled' : '' ?>">★</span>
                                        <?php endfor; ?>
                                    </div>
                                </td>
                                <td class="review-comment"><?= nl2br(htmlspecialchars($rev['coment'])) ?></td>
                                <td>
                                    <form method="POST" action="admin.php" style="display:inline" onsubmit="return confirm('Удалить отзыв?');">
                                        <input type="hidden" name="delete_review" value="<?= (int)$rev['id_otziv'] ?>">
                                        <button type="submit" class="btn btn-danger btn-sm">🗑</button>
                                    </form>
                                </td>
                            </tr>
                        <?php endforeach; ?>
                    </tbody>
                </table>
            </div>
        <?php endif; ?>
    </div>

    <!-- Записи на проверку -->
    <div class="admin-section">
        <h3>📋 Записи дневника (<?= count($pendingRecords) ?>)</h3>
        <?php if (empty($pendingRecords)): ?>
            <p class="text-muted">Записей нет</p>
        <?php else: ?>
            <div class="admin-table-wrapper">
                <table class="admin-table">
                    <thead>
                        <tr><th>№</th><th>Практикант</th><th>Дата</th><th>Задание</th><th>Часы</th><th>Статус</th><th>Действие</th></tr>
                    </thead>
                    <tbody>
                        <?php foreach ($pendingRecords as $rec): ?>
                            <tr>
                                <td><?= (int)$rec['id_zayavki'] ?></td>
                                <td><?= htmlspecialchars($rec['user_fio']) ?></td>
                                <td><?= htmlspecialchars($rec['data_zapisi']) ?></td>
                                <td><?= htmlspecialchars($rec['zadanie_name'] ?? '—') ?></td>
                                <td><?= (int)$rec['kolichestvo_chasov'] ?></td>
                                <td><span class="status-badge status-admin-<?= (int)$rec['id_statusi'] ?>"><?= htmlspecialchars($rec['status_name']) ?></span></td>
                                <td>
                                    <form method="POST" action="admin.php" class="status-form">
                                        <input type="hidden" name="request_id" value="<?= (int)$rec['id_zayavki'] ?>">
                                        <select name="status_id">
                                            <?php foreach ($statusi as $st): ?>
                                                <option value="<?= (int)$st['id_statusi'] ?>"
                                                    <?= (int)$rec['id_statusi'] === (int)$st['id_statusi'] ? 'selected' : '' ?>>
                                                    <?= htmlspecialchars($st['status']) ?>
                                                </option>
                                            <?php endforeach; ?>
                                        </select>
                                        <button type="submit" class="btn btn-sm">OK</button>
                                    </form>
                                </td>
                            </tr>
                        <?php endforeach; ?>
                    </tbody>
                </table>
            </div>
        <?php endif; ?>
    </div>

</section>
<?php
$content = ob_get_clean();
require __DIR__ . '/layout.php';