--  @owner: Lidiankun
-- 删除arrtest表中满足条件的记录
DELETE FROM arrtest WHERE a[2] IS NULL AND b IS NULL;

-- 查询arrtest表中指定数组元素的值
SELECT a,b,c FROM arrtest;