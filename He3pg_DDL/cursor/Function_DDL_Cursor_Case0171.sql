--  @owner: liangxiaohai
--  @testpoint:开启事务移动游标位置，结果集为空，移动游标到上一行；

-- 前置条件
DROP TABLE IF EXISTS cur_test_171;
CREATE TABLE cur_test_171 (
    c_id INT,
    c_num INT,
    c_name VARCHAR(10),
    c_city VARCHAR(10),
    c_add VARCHAR(20)
);

-- 结果集为空，移动游标到上一行，可移动，提取数据为空
START TRANSACTION;
DECLARE cursor171 CURSOR FOR SELECT * FROM cur_test_171 ORDER BY 1;
MOVE PRIOR IN cursor171;
FETCH FROM cursor171;
CLOSE cursor171;
COMMIT;

DROP TABLE cur_test_171;
