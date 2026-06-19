--  @owner: Lidiankun
-- 查询arrtest_s表中的数据
SELECT * FROM arrtest_s;

-- 查询arrtest_s表中指定数组切片的值
SELECT a[:3], b[:2][:2] FROM arrtest_s;

-- 查询arrtest_s表中指定数组切片的值
SELECT a[2:], b[2:][2:] FROM arrtest_s;

-- 查询arrtest_s表中完整数组的值
SELECT a[:], b[:] FROM arrtest_s;
