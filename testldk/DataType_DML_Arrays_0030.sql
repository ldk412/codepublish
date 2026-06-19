--  @owner: Lidiankun
-- 测试更新完整数组时数组大小不匹配的情况（会失败）
UPDATE arrtest_s SET a[:] = '{23, 24, 25}'
WHERE b[1][1]=11;

-- 插入NULL值到arrtest_s表
INSERT INTO arrtest_s VALUES(NULL, NULL);

-- 测试更新NULL值数组时失败的情况
UPDATE arrtest_s SET a[:] = '{11, 12, 13, 14, 15}'
WHERE b = null;  -- fail, no good with null

select * from arrtest_s;