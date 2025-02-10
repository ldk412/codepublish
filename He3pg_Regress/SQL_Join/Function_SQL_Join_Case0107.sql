-- @testpoint: Regress, Function, SQL_Join, 验证Hash Join在不同条件下的行为
-- @owner: sunhuiying

--step1: 创建表
CREATE TABLE simple (id INT);
CREATE TABLE join_bar (id INT);

--step2: 插入数据
INSERT INTO simple SELECT generate_series(1, 3);
INSERT INTO join_bar SELECT generate_series(1, 10000);

--step3: 查询数据（修正列引用）
EXPLAIN (COSTS OFF)
SELECT COUNT(*)
FROM simple r
         LEFT JOIN (
    SELECT b1.id FROM join_bar b1 JOIN join_bar b2 USING (id)
) ss ON r.id < ss.id + 1 AND r.id > ss.id - 1;

SELECT COUNT(*)
FROM simple r
         LEFT JOIN (
    SELECT b1.id FROM join_bar b1 JOIN join_bar b2 USING (id)
) ss ON r.id < ss.id + 1 AND r.id > ss.id - 1;

--step4: 清理表
DROP TABLE simple;
DROP TABLE join_bar;