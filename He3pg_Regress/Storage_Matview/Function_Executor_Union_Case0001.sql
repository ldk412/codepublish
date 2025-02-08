-- @testpoint: Regress, Function, Executor_Union
-- @owner: zhongshikang 
-- 创建基础表
drop table if exists mvtest_t;
CREATE TABLE mvtest_t (id int NOT NULL PRIMARY KEY, type text NOT NULL, amt numeric NOT NULL);
-- 插入数据
INSERT INTO mvtest_t VALUES
  (1, 'x', 2),
  (2, 'x', 3),
  (3, 'y', 5),
  (4, 'y', 7),
  (5, 'z', 11);
-- 预期：成功创建表并插入数据