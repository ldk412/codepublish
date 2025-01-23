--  @owner: liangxiaohai
--  @testpoint:cursor声明游标，使用value子句，子句类型为布尔类型；

START TRANSACTION;
DECLARE cursor20 CURSOR FOR VALUES 
    (TRUE, TRUE, TRUE, TRUE, TRUE, TRUE, TRUE, TRUE, TRUE),
    (FALSE, FALSE, FALSE, FALSE, FALSE, FALSE, FALSE, FALSE, FALSE);

FETCH FORWARD 2 FROM cursor20;
CLOSE cursor20;
COMMIT;