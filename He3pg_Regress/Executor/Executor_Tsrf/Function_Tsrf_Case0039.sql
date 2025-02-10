-- @testpoint: Regress, Function, Tsrf
-- @owner: lijing3 
-- 隐式引用（通过隐式 ORDER）所有列
SELECT DISTINCT ON (a) a, b, generate_series(1, 3) g
FROM (VALUES (3, 2), (3, 1), (1, 1), (1, 4), (5, 3), (5, 1)) AS t(a, b);

-- 在 DISTINCT ON 或 ORDER BY 中未引用
SELECT DISTINCT ON (a) a, b, generate_series(1, 3) g
FROM (VALUES (3, 2), (3, 1), (1, 1), (1, 4), (5, 3), (5, 1)) AS t(a, b)
ORDER BY a, b DESC;

-- 在 ORDER BY 中引用
SELECT DISTINCT ON (a) a, b, generate_series(1, 3) g
FROM (VALUES (3, 2), (3, 1), (1, 1), (1, 4), (5, 3), (5, 1)) AS t(a, b)
ORDER BY a, b DESC, g DESC;

-- 在 ORDER BY 和 DISTINCT ON 中引用
SELECT DISTINCT ON (a, b, g) a, b, generate_series(1, 3) g
FROM (VALUES (3, 2), (3, 1), (1, 1), (1, 4), (5, 3), (5, 1)) AS t(a, b)
ORDER BY a, b DESC, g DESC;

-- 只在 DISTINCT ON 中提到 SRF
SELECT DISTINCT ON (g) a, b, generate_series(1, 3) g
FROM (VALUES (3, 2), (3, 1), (1, 1), (1, 4), (5, 3), (5, 1)) AS t(a, b);