--  @owner: liangxiaohai
--  @testpoint:开启事务提取数据，结果集为空时，提取上一行数据，提取到空数据；

-- 前置条件
DROP TABLE IF EXISTS cur_test_94;
CREATE TABLE cur_test_94 (
    c_id INT,
    c_num INT,
    c_name VARCHAR(10),
    c_city VARCHAR(10),
    c_add VARCHAR(20)
);

-- 初始位置，结果集为空，尝试提取上一行数据
START TRANSACTION;
DECLARE cursor94 CURSOR FOR SELECT * FROM cur_test_94;
FETCH PRIOR FROM cursor94;  -- 由于结果集为空，不会返回任何数据
CLOSE cursor94;
COMMIT;

DROP TABLE cur_test_94;
