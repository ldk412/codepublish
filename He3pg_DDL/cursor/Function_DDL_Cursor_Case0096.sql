--  @owner: liangxiaohai
--  @testpoint:开启事务提取数据，初始位置为0，抓取上一行数据，提取为空


-- 前置条件
DROP TABLE IF EXISTS cur_test_96;
CREATE TABLE cur_test_96 (
    c_id INT,
    c_num INT,
    c_name VARCHAR(10),
    c_city VARCHAR(10),
    c_add VARCHAR(20)
);

INSERT INTO cur_test_96 VALUES
(1, 18, 'Allen', 'Beijing', 'AAAAABAAAAA'),
(2, 368, 'Bob', 'Shanghai', 'AAAAACAAAAA'),
(3, 59, 'Cathy', 'Shenzhen', 'AAAAADAAAAA'),
(4, 96, 'David', 'Suzhou', 'AAAAAEAAAAA'),
(5, 17, 'Edrwd', 'Fenghuang', 'AAAAAFAAAAA'),
(6, 253, 'Fendi', 'Changsha', 'AAAAAGAAAAA');

-- 初始位置，尝试向后抓取数据
START TRANSACTION;
DECLARE cursor96 CURSOR FOR SELECT * FROM cur_test_96;
FETCH BACKWARD FROM cursor96;  -- 由于游标在初始位置，不会返回任何数据
CLOSE cursor96;
COMMIT;

DROP TABLE cur_test_96;

