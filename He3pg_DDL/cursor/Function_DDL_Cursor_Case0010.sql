--  @owner: liangxiaohai
--  @testpoint:cursor声明游标，使用select全量查询，指定游标返回的行，返回结果为空，游标提取数据也为空；

--前置条件
DROP TABLE IF EXISTS cur_test_10;
CREATE TABLE cur_test_10 (
    c_id INT,
    c_num INT,
    c_name VARCHAR(10),
    c_city VARCHAR(10),
    c_add VARCHAR(20)
);

START TRANSACTION;
DECLARE cursor10 CURSOR FOR SELECT * FROM cur_test_10 ORDER BY c_id;
FETCH FROM cursor10;  -- 由于表为空，这里不会返回任何数据
CLOSE cursor10;
COMMIT;

DROP TABLE cur_test_10;

