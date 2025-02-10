-- @testpoint: Regress, Function, DDL_numerology
-- @owner:jiamin

--检查表是否存在，如果存在先删除表，预期成功
drop table if exists TEMP_GROUP;
drop table if exists FLOAT8_TBL;
drop table if exists INT4_TBL;
-- 创建表 TEMP_GROUP,成功
CREATE TABLE TEMP_GROUP (f1 INT4, f2 INT4, f3 FLOAT8);
CREATE TABLE INT4_TBL (f1 INT4, f2 INT4, f3 FLOAT8);
CREATE TABLE FLOAT8_TBL (f1 INT4, f2 INT4, f3 FLOAT8);

-- 向 TEMP_GROUP 表插入数据,成功
INSERT INTO TEMP_GROUP
  SELECT 1, (- i.f1), (- f.f1)
  FROM INT4_TBL i, FLOAT8_TBL f;

-- 向 TEMP_GROUP 表插入数据,成功
INSERT INTO TEMP_GROUP
  SELECT 2, i.f1, f.f1
  FROM INT4_TBL i, FLOAT8_TBL f;

-- 查询 TEMP_GROUP 表数据,成功
SELECT DISTINCT f1 AS two FROM TEMP_GROUP ORDER BY 1;

-- 使用 GROUP BY 查询 TEMP_GROUP 表数据,成功
SELECT f1 AS two, max(f3) AS max_float, min(f3) as min_float
  FROM TEMP_GROUP
  GROUP BY f1
  ORDER BY two, max_float, min_float;

-- 使用 GROUP BY 查询 TEMP_GROUP 表数据,成功
SELECT f1 AS two, max(f3) AS max_float, min(f3) AS min_float
  FROM TEMP_GROUP
  GROUP BY two
  ORDER BY two, max_float, min_float;

-- 使用 GROUP BY 查询 TEMP_GROUP 表数据,成功
SELECT f1 AS two, (max(f3) + 1) AS max_plus_1, (min(f3) - 1) AS min_minus_1
  FROM TEMP_GROUP
  GROUP BY f1
  ORDER BY two, min_minus_1;

-- 使用 GROUP BY 查询 TEMP_GROUP 表数据,成功
SELECT f1 AS two,
       max(f2) + min(f2) AS max_plus_min,
       min(f3) - 1 AS min_minus_1
  FROM TEMP_GROUP
  GROUP BY f1
  ORDER BY two, min_minus_1;

-- 清理环境；成功
DROP TABLE TEMP_GROUP;
DROP TABLE FLOAT8_TBL;
DROP TABLE INT4_TBL;