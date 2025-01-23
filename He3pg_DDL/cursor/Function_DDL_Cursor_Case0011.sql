--  @owner: liangxiaohai
--  @testpoint:cursor声明游标，使用select全量查询，指定游标返回的行，返回结果为非空；

--前置条件
DROP TABLE IF EXISTS cur_test_11;
CREATE TABLE cur_test_11 (
    c_id INT,
    c_num INT,
    c_name VARCHAR(10),
    c_city VARCHAR(10),
    c_add VARCHAR(20)
);

INSERT INTO cur_test_11 VALUES
(1, 18, 'Allen', 'Beijing', 'AAAAABAAAAA'),
(2, 368, 'Bob', 'Shanghai', 'AAAAACAAAAA'),
(3, 59, 'Cathy', 'Shenzhen', 'AAAAADAAAAA'),
(4, 96, 'David', 'Suzhou', 'AAAAAEAAAAA'),
(5, 17, 'Edrwd', 'Fenghuang', 'AAAAAFAAAAA'),
(6, 253, 'Fendi', 'Changsha', 'AAAAAGAAAAA');

START TRANSACTION;
DECLARE cursor11 CURSOR FOR SELECT * FROM cur_test_11;
FETCH NEXT FROM cursor11;  -- 提取游标中的第一行数据
CLOSE cursor11;
COMMIT;

DROP TABLE cur_test_11;

