--  @owner: Lidiankun
-- 更新arrtest_s表，设置完整数组的值
UPDATE arrtest_s SET a[:] = '{11, 12, 13, 14, 15}'
WHERE b[1][1]=11;

-- 查询arrtest_s表中的数据
SELECT * FROM arrtest_s;