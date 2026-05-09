-- Run this in MySQL as an admin (once).
-- It makes sure `root@localhost` uses a password and has access to `mvc_olx`.

CREATE DATABASE IF NOT EXISTS mvc_olx
  CHARACTER SET utf8mb4
  COLLATE utf8mb4_0900_ai_ci;

-- If your root account uses "auth_socket" (common on some installs), this switches it to password auth.
ALTER USER 'root'@'localhost' IDENTIFIED WITH mysql_native_password BY 'Sudeep@0311';

GRANT ALL PRIVILEGES ON mvc_olx.* TO 'root'@'localhost';
FLUSH PRIVILEGES;
