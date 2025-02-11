-- @testpoint: Regress, Function, DDL_Int8
-- @owner: zhangwenlin 
-- 绝对值和聚合函数，成功
SELECT q2, abs(q2) FROM INT8_TBL;
SELECT min(q1), min(q2) FROM INT8_TBL;
SELECT max(q1), max(q2) FROM INT8_TBL;