-- @testpoint: Regress, Function, Executor_Union
-- @owner: zhongshikang 
-- 创建基础表
-- drop table if exists mvtest_t;
-- CREATE TABLE mvtest_t (id int NOT NULL PRIMARY KEY, type text NOT NULL, amt numeric NOT NULL);
-- -- 插入数据
-- INSERT INTO mvtest_t VALUES
--                          (1, 'x', 2),
--                          (2, 'x', 3),
--                          (3, 'y', 5),
--                          (4, 'y', 7),
--                          (5, 'z', 11);
-- 创建普通视图
CREATE VIEW mvtest_tv AS SELECT type, sum(amt) AS totamt FROM mvtest_t GROUP BY type;
-- 查询视图
SELECT * FROM mvtest_tv ORDER BY type;
-- 预期：成功创建视图并查询到结果
-- 结果：
--  type | totamt
-- ------+--------
--  x    |      5
--  y    |     12
--  z    |     11
-- (3 rows)

-- 清理环境
-- DROP VIEW mvtest_tv CASCADE;