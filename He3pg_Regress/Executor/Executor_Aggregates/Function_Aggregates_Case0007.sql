-- @testpoint: Regress, Function, Aggregates
-- @owner: zhangwenlin 
-- 计算表 onek 中列 four 的非空值数量，成功
SELECT count(four) AS cnt_1000 FROM onek;

-- 计算表 onek 中列 four 的不同值数量，成功
SELECT count(DISTINCT four) AS cnt_4 FROM onek;