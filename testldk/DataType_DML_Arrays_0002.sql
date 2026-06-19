--  @owner: Lidiankun
--向 arrtest 表插入一条记录，其中 a 列插入了一个包含 5 个整数的数组，b 列插入了一个三维数组，c、d、f 和 g 列插入空数组。
INSERT INTO arrtest (a[1:5], b[1:1][1:2][1:2], c, d, f, g)
VALUES ('{1,2,3,4,5}', '{{{0,0},{1,2}}}', '{}', '{}', '{}', '{}');


select * from arrtest;
