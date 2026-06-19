--  @owner: Lidiankun
-- 更新arrtest表，设置整数数组a的前两个元素
UPDATE arrtest
SET a[1:2] = '{16,25}'
WHERE NOT a = '{}'::_int2;
