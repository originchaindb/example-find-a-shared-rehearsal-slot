-- Find a shared rehearsal slot
-- Run each statement separately in a fresh development database.

CREATE TABLE unishop.practicehours (id TEXT PRIMARY KEY, section TEXT, slot BIGINT);

INSERT INTO unishop.practicehours VALUES ('A', 'Brass', 9), ('B', 'Strings', 9), ('C', 'Brass', 10), ('D', 'Strings', 11), ('E', 'Winds', 9), ('F', 'Winds', 11);

SELECT slot, COUNT(*) AS replies
FROM unishop.practicehours
GROUP BY slot
ORDER BY slot;

SELECT slot
FROM unishop.practicehours 
GROUP BY slot HAVING COUNT(DISTINCT section) = 3;
