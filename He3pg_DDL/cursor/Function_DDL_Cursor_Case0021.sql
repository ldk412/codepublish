--  @owner: liangxiaohai
--  @testpoint:cursor声明游标，使用value子句，子句类型为字符类型；


START TRANSACTION;
DECLARE cursor21 CURSOR FOR VALUES 
    (CHAR 'char', VARCHAR(10) 'cursor test', CAST('type text' AS TEXT), TEXT 'type text');

FETCH FROM cursor21;
CLOSE cursor21;
COMMIT;