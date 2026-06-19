--  @owner: Lidiankun
--从 arrtest 表中选择 a 列的第二个元素、b 列的三维数组中的第一个元素的第一个元素的第一个元素、c 列的第二个元素、d 列的二维数组中的第一个元素的第一个元素以及 e 列的第一个元素，并将这些元素作为查询结果返回。
SELECT arrtest.a[1],
       arrtest.b[1][1][1],
       arrtest.c[1],
       arrtest.d[1][1],
       arrtest.e[0]
FROM arrtest;