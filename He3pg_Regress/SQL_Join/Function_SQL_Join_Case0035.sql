-- @testpoint: Regress, Function, SQL_Join, LEFT JOIN 重排序的回归测试
-- @owner: sunhuiying 
--step1: 创建临时表 tt3 和 tt4；expect: 成功
CREATE TEMP TABLE tt3 (f1 INT, f2 TEXT);
CREATE TEMP TABLE tt4 (f1 INT);

--step2: 插入数据；expect: 成功
INSERT INTO tt3 SELECT x, repeat('xyzzy', 100) FROM generate_series(1, 10000) x;
INSERT INTO tt4 VALUES (0), (1), (9999);

--step3: 创建索引并分析表；expect: 成功
CREATE INDEX tt3i ON tt3 (f1);
ANALYZE tt3;
ANALYZE tt4;

--step4: 执行查询；expect: 返回结果
SELECT a.f1
FROM tt4 a
LEFT JOIN (
    SELECT b.f1
    FROM tt3 b LEFT JOIN tt3 c ON (b.f1 = c.f1)
    WHERE c.f1 IS NULL
) AS d ON (a.f1 = d.f1)
WHERE d.f1 IS NULL;

--step5: 清理临时表；expect: 成功
DROP TABLE tt3;
DROP TABLE tt4;