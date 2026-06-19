--  @owner: Lidiankun
-- 更新arrtest表，设置三维数组b的部分元素
UPDATE arrtest
SET b[1:1][1:1][1:2] = '{113, 117}',
    b[1:1][1:2][2:2] = '{142, 147}'
WHERE array_dims(b) = '[1:1][1:2][1:2]';


-- 更新arrtest表，设置字符串数组c的第二个元素
UPDATE arrtest
SET c[2:2] = '{"new_word"}'
WHERE array_dims(c) is not null;
