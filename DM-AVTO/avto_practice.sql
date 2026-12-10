-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Хост: localhost
-- Время создания: Дек 10 2026 г., 08:24
-- Версия сервера: 10.4.32-MariaDB
-- Версия PHP: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- База данных: `avto_practice`
--

-- --------------------------------------------------------

--
-- Структура таблицы `news`
--

CREATE TABLE `news` (
  `id_news` int(11) NOT NULL,
  `title` varchar(255) NOT NULL,
  `content` text NOT NULL,
  `published_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `is_active` tinyint(1) NOT NULL DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

--
-- Дамп данных таблицы `news`
--

INSERT INTO `news` (`id_news`, `title`, `content`, `published_at`, `is_active`) VALUES
(1, 'Добро пожаловать в автомастерскую!', 'Мы рады приветствовать вас в системе ведения дневника производственной практики.', '2026-12-10 07:24:05', 1),
(2, 'Техника безопасности', 'Напоминаем о необходимости строгого соблюдения правил техники безопасности.', '2026-12-10 07:24:05', 1),
(3, 'Новое оборудование', 'В мастерскую поступил новый стенд для диагностики двигателей.', '2026-12-10 07:24:05', 1);

-- --------------------------------------------------------

--
-- Структура таблицы `otziv`
--

CREATE TABLE `otziv` (
  `id_otziv` int(11) NOT NULL,
  `coment` text DEFAULT NULL,
  `zvezda` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

-- --------------------------------------------------------

--
-- Структура таблицы `roles`
--

CREATE TABLE `roles` (
  `id_role` int(11) NOT NULL,
  `role_name` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

--
-- Дамп данных таблицы `roles`
--

INSERT INTO `roles` (`id_role`, `role_name`) VALUES
(1, 'практикант'),
(2, 'мастер-наставник');

-- --------------------------------------------------------

--
-- Структура таблицы `statusi`
--

CREATE TABLE `statusi` (
  `id_statusi` int(11) NOT NULL,
  `status` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

--
-- Дамп данных таблицы `statusi`
--

INSERT INTO `statusi` (`id_statusi`, `status`) VALUES
(1, 'утверждено'),
(2, 'на доработке'),
(3, 'заполнено');

-- --------------------------------------------------------

--
-- Структура таблицы `users`
--

CREATE TABLE `users` (
  `id_user` int(11) NOT NULL,
  `login` varchar(50) NOT NULL,
  `password` varchar(255) NOT NULL,
  `fio` varchar(255) NOT NULL,
  `phone` varchar(20) DEFAULT NULL,
  `email` varchar(255) NOT NULL,
  `group_name` varchar(100) DEFAULT NULL,
  `role_id` int(11) NOT NULL DEFAULT 1,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

--
-- Дамп данных таблицы `users`
--

INSERT INTO `users` (`id_user`, `login`, `password`, `fio`, `phone`, `email`, `group_name`, `role_id`, `created_at`) VALUES
(1, 'Master', 'Master12345', 'Петров Иван Сергеевич', '8(495)551-12-34', 'master@avto.ru', 'Старший мастер', 2, '2026-12-10 07:24:05'),
(2, 'Praktik1', 'Praktik123', 'Сидоров Алексей Дмитриевич', '8(925)123-45-67', 'praktik1@mail.ru', 'АТ-21', 1, '2026-12-10 07:24:05'),
(3, 'Praktik2', 'Praktik456', 'Козлов Михаил Андреевич', '8(916)987-65-43', 'praktik2@mail.ru', 'АТ-21', 1, '2026-12-10 07:24:05');

-- --------------------------------------------------------

--
-- Структура таблицы `zadania`
--

CREATE TABLE `zadania` (
  `id_zadaniya` int(11) NOT NULL,
  `zadanie` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

--
-- Дамп данных таблицы `zadania`
--

INSERT INTO `zadania` (`id_zadaniya`, `zadanie`) VALUES
(1, 'Диагностика двигателя'),
(2, 'Замена масла и фильтров'),
(3, 'Ремонт тормозной системы'),
(4, 'Шиномонтаж и балансировка'),
(5, 'Ремонт подвески'),
(6, 'Компьютерная диагностика'),
(7, 'Замена ремня ГРМ'),
(8, 'Ремонт электрооборудования');

-- --------------------------------------------------------

--
-- Структура таблицы `zayvka`
--

CREATE TABLE `zayvka` (
  `id_zayavki` int(11) NOT NULL,
  `polzovatelya_id` int(11) DEFAULT NULL,
  `data_zapisi` date NOT NULL,
  `zadaniya_id` int(11) DEFAULT NULL,
  `soderzhanie` text DEFAULT NULL,
  `kolichestvo_chasov` int(11) DEFAULT NULL,
  `master_oznacomilsya` tinyint(1) DEFAULT 0,
  `status_id` int(11) DEFAULT NULL,
  `otziv_id` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

--
-- Дамп данных таблицы `zayvka`
--

INSERT INTO `zayvka` (`id_zayavki`, `polzovatelya_id`, `data_zapisi`, `zadaniya_id`, `soderzhanie`, `kolichestvo_chasov`, `master_oznacomilsya`, `status_id`, `otziv_id`) VALUES
(1, 2, '2026-11-01', 1, 'Провёл диагностику двигателя автомобиля ВАЗ-2114. Выявлены неисправности в системе зажигания.', 8, 1, 1, NULL),
(2, 2, '2026-11-03', 2, 'Замена масла и масляного фильтра на Toyota Camry. Работа выполнена под руководством мастера.', 6, 1, 3, NULL),
(3, 3, '2026-11-02', 3, 'Ремонт тормозной системы: замена тормозных колодок и дисков на Ford Focus.', 7, 0, 1, NULL);

--
-- Индексы сохранённых таблиц
--

--
-- Индексы таблицы `news`
--
ALTER TABLE `news`
  ADD PRIMARY KEY (`id_news`);

--
-- Индексы таблицы `otziv`
--
ALTER TABLE `otziv`
  ADD PRIMARY KEY (`id_otziv`);

--
-- Индексы таблицы `roles`
--
ALTER TABLE `roles`
  ADD PRIMARY KEY (`id_role`);

--
-- Индексы таблицы `statusi`
--
ALTER TABLE `statusi`
  ADD PRIMARY KEY (`id_statusi`);

--
-- Индексы таблицы `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id_user`),
  ADD UNIQUE KEY `login` (`login`),
  ADD UNIQUE KEY `email` (`email`),
  ADD KEY `role_id` (`role_id`);

--
-- Индексы таблицы `zadania`
--
ALTER TABLE `zadania`
  ADD PRIMARY KEY (`id_zadaniya`);

--
-- Индексы таблицы `zayvka`
--
ALTER TABLE `zayvka`
  ADD PRIMARY KEY (`id_zayavki`),
  ADD KEY `polzovatelya_id` (`polzovatelya_id`),
  ADD KEY `zadaniya_id` (`zadaniya_id`),
  ADD KEY `status_id` (`status_id`),
  ADD KEY `otziv_id` (`otziv_id`);

--
-- AUTO_INCREMENT для сохранённых таблиц
--

--
-- AUTO_INCREMENT для таблицы `news`
--
ALTER TABLE `news`
  MODIFY `id_news` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT для таблицы `otziv`
--
ALTER TABLE `otziv`
  MODIFY `id_otziv` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT для таблицы `roles`
--
ALTER TABLE `roles`
  MODIFY `id_role` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT для таблицы `statusi`
--
ALTER TABLE `statusi`
  MODIFY `id_statusi` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT для таблицы `users`
--
ALTER TABLE `users`
  MODIFY `id_user` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT для таблицы `zadania`
--
ALTER TABLE `zadania`
  MODIFY `id_zadaniya` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT для таблицы `zayvka`
--
ALTER TABLE `zayvka`
  MODIFY `id_zayavki` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- Ограничения внешнего ключа сохраненных таблиц
--

--
-- Ограничения внешнего ключа таблицы `users`
--
ALTER TABLE `users`
  ADD CONSTRAINT `users_ibfk_1` FOREIGN KEY (`role_id`) REFERENCES `roles` (`id_role`);

--
-- Ограничения внешнего ключа таблицы `zayvka`
--
ALTER TABLE `zayvka`
  ADD CONSTRAINT `zayvka_ibfk_1` FOREIGN KEY (`polzovatelya_id`) REFERENCES `users` (`id_user`),
  ADD CONSTRAINT `zayvka_ibfk_2` FOREIGN KEY (`zadaniya_id`) REFERENCES `zadania` (`id_zadaniya`),
  ADD CONSTRAINT `zayvka_ibfk_3` FOREIGN KEY (`status_id`) REFERENCES `statusi` (`id_statusi`),
  ADD CONSTRAINT `zayvka_ibfk_4` FOREIGN KEY (`otziv_id`) REFERENCES `otziv` (`id_otziv`) ON DELETE SET NULL;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
