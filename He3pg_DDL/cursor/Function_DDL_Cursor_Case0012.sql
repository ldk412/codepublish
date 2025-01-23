--  @owner: liangxiaohai
--  @testpoint:cursor声明游标，使用select限定条件(where)查询，指定游标返回的行；

--前置条件
DROP TABLE IF EXISTS cur_test_12;
CREATE TABLE cur_test_12 (
    c_id INT,
    c_num INT,
    c_name VARCHAR(10),
    c_city VARCHAR(10),
    c_add VARCHAR(20)
);

INSERT INTO cur_test_12 VALUES
(1, 18, 'Allen', 'Beijing', 'AAAAABAAAAA'),
(21, 368, 'Bob', 'Shanghai', 'AAAAACAAAAA'),
(3, 59, 'Cathy', 'Shenzhen', 'AAAAADAAAAA'),
(4, 96, 'David', 'Suzhou', 'AAAAAEAAAAA'),
(5, 17, 'Edrwd', 'Fenghuang', 'AAAAAFAAAAA'),
(61, 253, 'Fendi', 'Changsha', 'AAAAAGAAAAA');

START TRANSACTION;
DECLARE cursor12 CURSOR FOR SELECT * FROM cur_test_12 WHERE CAST(c_id AS TEXT) LIKE '%1';
FETCH FROM cursor12;  -- 提取游标中的数据
CLOSE cursor12;
COMMIT;

DROP TABLE cur_test_12;

