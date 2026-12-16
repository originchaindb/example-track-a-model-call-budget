-- Track a model call budget
-- Run each statement separately in a fresh development database.

CREATE TABLE unishop.usage_log (id TEXT PRIMARY KEY, sent BIGINT, received BIGINT, cached BIGINT);

INSERT INTO unishop.usage_log VALUES ('A', 100, 20, 40), ('B', 200, 50, 100), ('C', 80, 30, 0);

SELECT id, sent - cached AS fresh
FROM unishop.usage_log
ORDER BY id;

SELECT SUM(sent - cached) AS fresh, SUM(received) AS replies
FROM unishop.usage_log;
