--  @owner: liangxiaohai
--  @testpoint:cursor声明游标，使用value子句，子句长度为多行；


START TRANSACTION;
DECLARE cursor17 CURSOR FOR VALUES (0, 1), (1, 2), (2, 3), (3, 4), (4, 5);
FETCH FROM cursor17;
CLOSE cursor17;
COMMIT;


