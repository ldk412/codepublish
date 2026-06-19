--  @owner: Lidiankun
-- 更新arrtest表，设置整数数组a的第四个元素为NULL
UPDATE arrtest SET a[4] = NULL WHERE a[2] IS NULL;

-- 查询arrtest表中整数数组a的值，筛选出第二个元素为NULL的记录
SELECT a FROM arrtest WHERE a[2] IS NULL;