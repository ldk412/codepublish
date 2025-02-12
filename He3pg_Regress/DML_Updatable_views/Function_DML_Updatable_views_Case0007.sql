-- @testpoint: Regress, Function, DML_Updatable_views, 创建基于序列的视图
-- @owner: sunhuiying 
-- step1: 创建序列; expect: 成功
CREATE SEQUENCE uv_seq;

-- step2: 创建视图; expect: 成功
CREATE VIEW ro_view19 AS SELECT * FROM uv_seq;

-- step3: 查询视图; expect: 成功
SELECT * FROM ro_view19;

-- 预期结果：
-- next_val
-- -----------
-- 1

-- step4: 清理序列和视图; expect: 成功
DROP VIEW ro_view19;
DROP SEQUENCE uv_seq;