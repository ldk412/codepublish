--  @owner: Lidiankun
-- 查询arrtest表中指定数组切片的值
SELECT a[1:3],
       b[1:1][1:2][1:2],
       c[1:2],
       d[1:1][2:2]
FROM arrtest;
