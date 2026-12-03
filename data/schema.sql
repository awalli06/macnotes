-- Schema only: original exported account and note rows removed.

CREATE TABLE `users` (
  `macID` varchar(100) NOT NULL,
  `username` varchar(200) NOT NULL,
  `email` varchar(200) NOT NULL,
  `password` varchar(200) NOT NULL,
  `role` enum('STUDENT','INSTRUCTOR','TA') NOT NULL DEFAULT 'STUDENT',
  `number_uploads` int(11) NOT NULL DEFAULT 0,
  `num_downloads` int(11) NOT NULL DEFAULT 0,
  `average_rating` float NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

ALTER TABLE `users`
  ADD PRIMARY KEY (`macID`);

CREATE TABLE `admins` (
  `id` int(11) NOT NULL,
  `macID` varchar(200) NOT NULL,
  `username` varchar(200) NOT NULL,
  `email` varchar(200) NOT NULL,
  `password` varchar(200) NOT NULL,
  `course_code` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

ALTER TABLE `admins`
  ADD PRIMARY KEY (`id`);

ALTER TABLE `admins`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

CREATE TABLE `mfiles` (
  `macID` varchar(100) NOT NULL,
  `filename` varchar(200) NOT NULL,
  `filetitle` varchar(200) NOT NULL,
  `coursecode` varchar(100) NOT NULL,
  `filesize` int(11) NOT NULL,
  `filetype` varchar(100) NOT NULL,
  `description` varchar(200) NOT NULL,
  `download-number` int(11) NOT NULL DEFAULT 0,
  `upload_time` timestamp NOT NULL DEFAULT current_timestamp(),
  `rating1` int(11) NOT NULL DEFAULT 0,
  `rating2` int(11) NOT NULL DEFAULT 0,
  `rating3` int(11) NOT NULL DEFAULT 0,
  `rating4` int(11) NOT NULL DEFAULT 0,
  `rating5` int(11) NOT NULL DEFAULT 0,
  `count` int(11) NOT NULL DEFAULT 0,
  `rating` float NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

ALTER TABLE `mfiles`
  ADD PRIMARY KEY (`filename`),
  ADD KEY `macID` (`macID`);

CREATE TABLE `downloadedfiles` (
  `filename` varchar(100) NOT NULL,
  `macIDofDownloader` varchar(12) NOT NULL,
  `macIDofUploader` varchar(12) NOT NULL,
  `filetitle` varchar(100) NOT NULL,
  `coursecode` varchar(4) NOT NULL,
  `description` varchar(200) NOT NULL,
  `download-number` int(11) NOT NULL,
  `rating` int(11) NOT NULL,
  `upload_time` date NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

CREATE TABLE `ratings` (
  `filename` varchar(200) NOT NULL,
  `macID` varchar(200) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

ALTER TABLE `ratings`
  ADD PRIMARY KEY (`filename`,`macID`),
  ADD KEY `macID` (`macID`);
