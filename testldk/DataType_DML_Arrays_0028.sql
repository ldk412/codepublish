--  @owner: Lidiankun
-- 更新arrtest_s表，设置数组切片的值
UPDATE arrtest_s SET a[:3] = '{11, 12, 13}', b[:2][:2] = '{{11,12}, {14,15}}'
WHERE array_lower(a,1) = 1;

-- 查询arrtest_s表中的数据
SELECT * FROM arrtest_s;