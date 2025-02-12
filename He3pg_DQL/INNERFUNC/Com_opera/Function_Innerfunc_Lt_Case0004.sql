-- @owner: yuchen
-- @testpoint: 比较操作符<=，二进制类型
-- 二进制类型,比较的是数值大小
SELECT '101010101010'::bytea <= '101010101009'::bytea;
SELECT '101010101010'::bytea <= '101010101010'::bytea;
SELECT decode('68656c6c6f', 'hex') <= decode('68656c6c6f', 'hex');
