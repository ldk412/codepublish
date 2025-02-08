-- @testpoint: Regress, Function, DDL_numeric
-- @owner:jiamin
-- 检查数值字段溢出，成功
CREATE TABLE fract_only (id int, val numeric(4,4));
INSERT INTO fract_only VALUES (1, '0.0');
INSERT INTO fract_only VALUES (2, '0.1');
-- 下面的插入会失败，因为超出精度范围
INSERT INTO fract_only VALUES (3, '1.0'); -- 预期失败，跳过执行
INSERT INTO fract_only VALUES (4, '-0.9999');
INSERT INTO fract_only VALUES (5, '0.99994');
-- 下面的插入会失败，因为超出精度范围
INSERT INTO fract_only VALUES (6, '0.99995'); -- 预期失败，跳过执行
INSERT INTO fract_only VALUES (7, '0.00001');
INSERT INTO fract_only VALUES (8, '0.00017');
SELECT * FROM fract_only;
-- 预期结果：
--   id |   val   
----+---------
--    1 |  0.0000
--    2 |  0.1000
--    4 | -0.9999
--    5 |  0.9999
--    7 |  0.0000
--    8 |  0.0002
-- (6 rows)
DROP TABLE fract_only;