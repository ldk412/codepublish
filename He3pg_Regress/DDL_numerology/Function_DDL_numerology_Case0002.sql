-- @testpoint: Regress, Function, DDL_numerology
-- @owner:jiamin
--检查表是否存在，如果存在先删除表，预期成功
drop table if exists TEMP_INT4;
drop table if exists FLOAT8_TBL;
drop table if exists INT2_TBL;
-- 创建表,成功
CREATE TABLE TEMP_INT4 (f1 INT4);
CREATE TABLE FLOAT8_TBL (f1 INT4);
CREATE TABLE INT2_TBL (f1 INT4);
-- 向 TEMP_INT4 表插入数据,成功
INSERT INTO TEMP_INT4 (f1)
  SELECT int4(f1) FROM FLOAT8_TBL
  WHERE (f1 > -2147483647) AND (f1 < 2147483647);

-- 向 TEMP_INT4 表插入数据,成功
INSERT INTO TEMP_INT4 (f1)
  SELECT int4(f1) FROM INT2_TBL;

-- 查询 TEMP_INT4 表数据,成功
SELECT '' AS nine, f1 FROM TEMP_INT4
  ORDER BY f1;

-- 清理环境；成功
DROP TABLE TEMP_INT4;
DROP TABLE FLOAT8_TBL;
DROP TABLE INT2_TBL;