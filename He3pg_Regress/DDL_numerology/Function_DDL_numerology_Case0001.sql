-- @testpoint: Regress, Function, DDL_numerology
-- @owner:jiamin

--检查表是否存在，如果存在先删除表，预期成功
drop table if exists TEMP_FLOAT;
-- 创建表 TEMP_FLOAT,成功
CREATE TABLE TEMP_FLOAT (f1 FLOAT8);

-- 向 TEMP_FLOAT 表插入数据,成功
INSERT INTO TEMP_FLOAT (f1)
  SELECT float8(f1) FROM TEMP_FLOAT;

-- 向 TEMP_FLOAT 表插入数据,成功
INSERT INTO TEMP_FLOAT (f1)
  SELECT float8(f1) FROM TEMP_FLOAT;

-- 查询 TEMP_FLOAT 表数据,成功
SELECT '' AS ten, f1 FROM TEMP_FLOAT
  ORDER BY f1;
-- 清理环境；成功
DROP TABLE TEMP_FLOAT;
