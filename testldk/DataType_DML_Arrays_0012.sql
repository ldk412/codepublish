--  @owner: Lidiankun
-- 查询arrtest表中数组的维度范围
SELECT array_dims(a) AS a,array_dims(b) AS b,array_dims(c) AS c
FROM arrtest;