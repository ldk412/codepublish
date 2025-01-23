--  @owner: liangxiaohai
--  @testpoint:cursor声明游标，使用value子句，子句长度为单行；


START TRANSACTION;

-- 声明游标
DECLARE cursor16 CURSOR FOR VALUES (0, 1);

-- 提取数据
FETCH FROM cursor16;

-- 关闭游标
CLOSE cursor16;

-- 提交事务
COMMIT;


