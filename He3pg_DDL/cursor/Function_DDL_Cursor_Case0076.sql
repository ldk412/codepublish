--  @owner: liangxiaohai
--  @testpoint:开启事务提取数据，参数为first/absolute 1，抓取查询的第一行；

--前置条件
-- 前置条件
DROP TABLE IF EXISTS cur_test_76;
CREATE TABLE cur_test_76 (
    c_id INT,
    c_num INT,
    c_name VARCHAR(10),
    c_city VARCHAR(10),
    c_add VARCHAR(20)
);

INSERT INTO cur_test_76 VALUES
(1, 18, 'Allen', 'Beijing', 'AAAAABAAAAA'),
(2, 368, 'Bob', 'Shanghai', 'AAAAACAAAAA'),
(3, 59, 'Cathy', 'Shenzhen', 'AAAAADAAAAA'),
(4, 96, 'David', 'Suzhou', 'AAAAAEAAAAA'),
(5, 17, 'Edrwd', 'Fenghuang', 'AAAAAFAAAAA'),
(6, 253, 'Fendi', 'Changsha', 'AAAAAGAAAAA');

-- 初始位置，first
START TRANSACTION;
DECLARE cursor76_1 CURSOR FOR SELECT * FROM cur_test_76 ORDER BY c_id;
FETCH FIRST FROM cursor76_1;  
CLOSE cursor76_1;
COMMIT;

-- 初始位置，absolute 1
START TRANSACTION;
DECLARE cursor76_2 CURSOR FOR SELECT * FROM cur_test_76 ORDER BY c_id;
FETCH ABSOLUTE 1 FROM cursor76_2;  
CLOSE cursor76_2;
COMMIT;

DROP TABLE cur_test_76;
