--  @owner: Lidiankun
--向 arrtest 表插入了两条记录，第一条记录插入一个包含多个整数、二维数组、字符串数组、浮点数数组、定长字符串数组和变长字符串数组的记录。
INSERT INTO arrtest (a, b[1:2][1:2], c, d, e, f, g)
VALUES ('{11,12,23}', '{{3,4},{4,5}}', '{"foobar"}',
        '{{"elt1", "elt2"}}', '{"3.4", "6.7"}',
        '{"abc","abcde"}', '{"abc","abcde"}');

--第二条记录插入一个包含空数组、一维数组、字符串数组和字符串数组的记录。
INSERT INTO arrtest (a, b[1:2], c, d[1:2])
VALUES ('{}', '{3,4}', '{foo,bar}', '{bar,foo}');

select * from arrtest;