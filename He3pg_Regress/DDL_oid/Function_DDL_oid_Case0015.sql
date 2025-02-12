-- @testpoint: Regress, Function, DDL_oid
-- @owner:jiamin
--检查表是否存在，如果存在先删除表，预期成功
drop table if exists OID_TBL;
-- 创建表，成功
CREATE TABLE OID_TBL(f1 oid);
-- 测试用例：插入有效 OID 值，成功
INSERT INTO OID_TBL(f1) VALUES ('1234');
INSERT INTO OID_TBL(f1) VALUES ('1235');
INSERT INTO OID_TBL(f1) VALUES ('987');
INSERT INTO OID_TBL(f1) VALUES ('-1040'); -- 负值在 OID 类型中会被转换为无符号值
INSERT INTO OID_TBL(f1) VALUES ('99999999');
INSERT INTO OID_TBL(f1) VALUES ('5     '); -- 带尾部空格
INSERT INTO OID_TBL(f1) VALUES ('   10  '); -- 带前后空格
INSERT INTO OID_TBL(f1) VALUES ('	  15 	  '); -- 带前后硬制表符

-- 查询不等于特定 OID 值，成功
SELECT '' AS five, o.* FROM OID_TBL o WHERE o.f1 <> '1234';
-- 输出：
--  five |     f1     
-- ------+------------
--       |       1235
--       |        987
--       | 4294966256
--       |   99999999
--       |          5
--       |         10
--       |         15
-- (7 rows)

-- 删除表，成功
DROP TABLE OID_TBL;