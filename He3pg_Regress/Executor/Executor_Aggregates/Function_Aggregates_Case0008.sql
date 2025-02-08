-- @testpoint: Regress, Function, Aggregates
-- @owner: zhangwenlin 
-- 按列 ten 分组，计算每组的列 four 的非空值数量和总和，成功
select ten, count(*), sum(four) from onek
group by ten order by ten;

-- 按列 ten 分组，计算每组的列 four 的非空值数量和不同值的总和，成功
select ten, count(four), sum(DISTINCT four) from onek
group by ten order by ten;