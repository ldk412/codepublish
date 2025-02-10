-- @testpoint: Regress, Function, DDL_numerology
-- @owner:jiamin

--检查表是否存在，如果存在先删除表，预期成功
drop table if exists TEMP_INT2;
drop table if exists FLOAT8_TBL;
drop table if exists INT4_TBL;
-- 创建表,成功
CREATE TABLE TEMP_INT2 (f1 INT2);
CREATE TABLE FLOAT8_TBL (f1 INT2);
CREATE TABLE INT4_TBL (f1 INT2);
-- 向 TEMP_INT2 表插入数据,成功
INSERT INTO TEMP_INT2 (f1)
  SELECT int2(f1) FROM FLOAT8_TBL
  WHERE (f1 >= -32767) AND (f1 <= 32767);

-- 向 TEMP_INT2 表插入数据,成功
INSERT INTO TEMP_INT2 (f1)
  SELECT int2(f1) FROM INT4_TBL
  WHERE (f1 >= -32767) AND (f1 <= 32767);

-- 查询 TEMP_INT2 表数据,成功
SELECT '' AS five, f1 FROM TEMP_INT2
  ORDER BY f1;
-- 清理环境；成功
DROP TABLE TEMP_INT2;
DROP TABLE FLOAT8_TBL;
DROP TABLE INT4_TBL;