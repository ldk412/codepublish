--  @owner: liangxiaohai
--  @testpoint:cursor声明游标，使用value子句，子句类型为网络地址类型；


START TRANSACTION;
DECLARE cursor25 CURSOR FOR VALUES 
    (broadcast('192.168.1.5/24'), abbrev(inet '10.1.0.0/16'));

FETCH FROM cursor25;
CLOSE cursor25;
COMMIT;