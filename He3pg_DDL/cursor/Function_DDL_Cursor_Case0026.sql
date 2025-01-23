--  @owner: liangxiaohai
--  @testpoint:cursor声明游标，使用value子句，子句类型为文本搜索类型；


START TRANSACTION;
DECLARE cursor26 CURSOR FOR VALUES 
    ('a fat cat sat on a mat and ate a fat rat'::tsvector);

FETCH FROM cursor26;
CLOSE cursor26;
COMMIT;

