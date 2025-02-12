-- @testpoint: Regress, Function, DDL_Polymorphism
-- @owner: lidiankun

--测试用例46: 测试多态性函数的命名参数和默认值。预期结果：成功
--Step 1: 创建多态性函数
CREATE FUNCTION dfunc(a anyelement, b anyelement = null, flag bool = true) RETURNS anyelement AS $$
SELECT CASE WHEN $3 THEN $1 ELSE $2 END;
$$ LANGUAGE sql;
/
DROP TABLE IF EXISTS int8_tbl;
CREATE TABLE int8_tbl (q1 int8, q2 int8);
INSERT INTO int8_tbl (q1, q2) VALUES
                                  (-1, -2),
                                  (0, 0),
                                  (1, 2),
                                  (2, 1),
                                  (3, 3);

--Step 2: 测试函数
CREATE VIEW dfview AS
   SELECT q1, q2,
     dfunc(q1,q2, flag := q1>q2) as c3,
     dfunc(q1, flag := q1<q2, b := q2) as c4
     FROM int8_tbl;

SELECT * FROM dfview;
\d+ dfview
DROP VIEW dfview;
DROP  FUNCTION IF EXISTS dfunc(a anyelement, b anyelement, flag bool);


