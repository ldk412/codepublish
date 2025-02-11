-- @testpoint: Regress, Function, DDL_text
-- @owner:jiamin
--检查表是否存在，如果存在先删除表，预期成功
drop table if exists TEXT_TBL;
-- 创建表 TEXT_TBL，成功
CREATE TABLE TEXT_TBL (f1 text);
-- 向表 TEXT_TBL 插入数据，成功
INSERT INTO TEXT_TBL VALUES ('doh!');
INSERT INTO TEXT_TBL VALUES ('hi de ho neighbor');

-- 查询表 TEXT_TBL 中的所有数据，成功
SELECT '' AS two, * FROM TEXT_TBL;
-- 预期结果：
-- two |        f1
-- -----+-------------------
--      | doh!
--      | hi de ho neighbor
-- (2 rows)

-- 删除表，成功
DROP TABLE TEXT_TBL;