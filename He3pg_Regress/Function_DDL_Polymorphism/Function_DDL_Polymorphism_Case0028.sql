-- @testpoint: Regress, Function, DDL_Polymorphism
-- @owner: lidiankun

--测试用例28: 测试多态性 SQL 函数的内联。预期结果：成功
--Step 1: 创建多态性函数
CREATE TABLE int4_tbl (f1 int4);
INSERT INTO int4_tbl (f1) VALUES (-1), (0), (1), (2), (3);
CREATE TABLE int8_tbl (q2 int8);
INSERT INTO int8_tbl (q2) VALUES (-1), (0), (1), (2), (3);

CREATE FUNCTION bleat(int) RETURNS int AS $$
BEGIN
  RAISE NOTICE 'bleat %', $1;
  RETURN $1;
END$$ LANGUAGE plpgsql;
/
CREATE FUNCTION sql_if(bool, anyelement, anyelement) RETURNS anyelement AS $$
SELECT CASE WHEN $1 THEN $2 ELSE $3 END $$ LANGUAGE sql;
/
--Step 2: 测试内联行为
SELECT f1, sql_if(f1 > 0, bleat(f1), bleat(f1 + 1)) FROM int4_tbl;
SELECT q2, sql_if(q2 > 0, q2, q2 + 1) FROM int8_tbl;



