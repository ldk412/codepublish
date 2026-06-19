--  @owner: Lidiankun
-- 查询arrtest表中满足条件的数组元素
SELECT *
FROM arrtest
WHERE a[1] > 5 and
    c = '{"foobar"}'::_name;
