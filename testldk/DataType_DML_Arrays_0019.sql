--  @owner: Lidiankun
-- 插入包含NULL值的数组数据到arrtest表
INSERT INTO arrtest(a) VALUES('{1,null,3}');

-- 查询arrtest表中整数数组a的值
SELECT a FROM arrtest;