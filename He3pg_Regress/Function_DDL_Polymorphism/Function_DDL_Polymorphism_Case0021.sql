-- @testpoint: Regress, Function, DDL_Polymorphism
-- @owner: lidiankun

--测试用例21: 测试调用多态性聚合函数。预期结果：成功
--Step 1: 插入测试数据
CREATE  TABLE t(f1 int, f2 int[], f3 text);
INSERT INTO t VALUES (1, ARRAY[1], 'a');
INSERT INTO t VALUES (1, ARRAY[11], 'b');
INSERT INTO t VALUES (1, ARRAY[111], 'c');
INSERT INTO t VALUES (2, ARRAY[2], 'a');
INSERT INTO t VALUES (2, ARRAY[22], 'b');
INSERT INTO t VALUES (2, ARRAY[222], 'c');
INSERT INTO t VALUES (3, ARRAY[3], 'a');
INSERT INTO t VALUES (3, ARRAY[3], 'b');

--Step 2: 调用多态性聚合函数
SELECT f3, myaggp01a(*) FROM t GROUP BY f3 ORDER BY f3;




