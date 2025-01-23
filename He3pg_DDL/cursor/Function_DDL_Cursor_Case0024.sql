--  @owner: liangxiaohai
--  @testpoint:cursor声明游标，使用value子句，子句类型为几何类型；


START TRANSACTION;
DECLARE cursor24 CURSOR FOR VALUES 
    (box(circle '((0,0),2.0)')::box, diameter(circle '((0,0),2.0)')::float);

FETCH FROM cursor24;
CLOSE cursor24;
COMMIT;
