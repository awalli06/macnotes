<?php
/** Database connection. Original connection implementation credited Sepanta Kamali. */
try {
    $dbh = new PDO(
        getenv('MACNOTES_DB_DSN') ?: 'mysql:host=127.0.0.1;dbname=macnotes;charset=utf8mb4',
        getenv('MACNOTES_DB_USER') ?: '',
        getenv('MACNOTES_DB_PASSWORD') ?: '',
        [PDO::ATTR_ERRMODE => PDO::ERRMODE_EXCEPTION]
    );
} catch (Exception $e) {
    http_response_code(500);
    die('Database connection unavailable. Check local environment settings.');
}
