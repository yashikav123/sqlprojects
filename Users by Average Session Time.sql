WITH t1 AS (
  SELECT user_id, 
         max(timestamp) FILTER(WHERE action = 'page_load') AS load_ts,
         min(timestamp) FILTER(WHERE action = 'page_exit') AS exit_ts,
         DATE(timestamp) AS day
  FROM facebook_web_log
  WHERE action IN ('page_load','page_exit')
  GROUP BY user_id, DATE(timestamp)
),
t2 AS (
  SELECT user_id,
         EXTRACT(EPOCH FROM (exit_ts - load_ts)) AS session_time
  FROM t1
  WHERE exit_ts > load_ts
)
SELECT user_id,
       AVG(session_time) AS avg_session_time
FROM t2
GROUP BY user_id
ORDER BY user_id;
