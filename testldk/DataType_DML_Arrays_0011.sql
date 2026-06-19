--  @owner: Lidiankun
-- 查询arrtest表中数组的维度数量
SELECT array_ndims(a) AS a,array_ndims(b) AS b,array_ndims(c) AS c
FROM arrtest;