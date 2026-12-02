WITH multiple_devices AS (SELECT u.user_id
FROM user_sessions u
JOIN devices d
USING(device_id)
GROUP BY u.user_id
HAVING COUNT(DISTINCT d.device_type) > 1)

SELECT u.user_id, d.os_name, d.device_type, u.session_start
FROM user_sessions u
JOIN devices d
USING(device_id)
WHERE u.user_id IN (SELECT user_id FROM multiple_devices)
