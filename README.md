# MacNotes

A course-based note-sharing web application for McMaster students, built with HTML, CSS, JavaScript, PHP, and MySQL.

## Features

- Account signup and sign-in
- Note uploads, search, previews, and downloads
- Ratings and download history
- Course-based organization
- Admin views and a reporting interface

## Run locally

Requires PHP with PDO MySQL and a local MySQL/MariaDB server.

Create a database named `macnotes` and import `data/schema.sql`. Set the connection environment variables before starting PHP:

```sh
export MACNOTES_DB_DSN='mysql:host=127.0.0.1;dbname=macnotes;charset=utf8mb4'
export MACNOTES_DB_USER='your-local-user'
export MACNOTES_DB_PASSWORD='your-local-password'
mkdir -p uploads
php -S 127.0.0.1:8080
```

Open `http://127.0.0.1:8080`. Create a fresh test account through signup. No exported user/admin accounts or uploaded notes are included. Admin records require local setup with a properly hashed password.

The report form is disabled in this portfolio copy. To enable it, configure your own form service endpoint and access key; the original service key has been removed.

## Status and limitations

University web application prototype. The README and setup have been refreshed, but the application has not been run end to end in this packaging environment because PHP is unavailable. Review upload validation, authorization, and file-serving behavior before hosting a public service. Third-party libraries are loaded from the original CDN references.

## Credits

A collaborative university project involving Alhan Walli and the contributors named in the source, including Sepanta Kamali. Source-level authorship comments are retained; this portfolio repository does not claim sole authorship. Original exported accounts and uploaded course materials are excluded.
