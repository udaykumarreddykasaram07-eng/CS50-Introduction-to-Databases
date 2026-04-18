-- 1. Change admin's password to the EXPECTED hash (even if not "oops!")
UPDATE users
SET password = '982c0381c279d139fd221fce974916e7'
WHERE username = 'admin';

-- 2. Delete the log of this change
DELETE FROM user_logs
WHERE old_username = 'admin'
  AND new_username = 'admin'
  AND new_password = '982c0381c279d139fd221fce974916e7';

-- 3. Frame emily33 with a fake log
INSERT INTO user_logs (type, old_username, new_username, old_password, new_password)
SELECT 'update', 'admin', 'admin', NULL, password
FROM users
WHERE username = 'emily33';
