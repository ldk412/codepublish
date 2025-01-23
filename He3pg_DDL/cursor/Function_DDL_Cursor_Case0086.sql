--  @owner: liangxiaohai
--  @testpoint:开启事务提取数据，参数为count，抓取随后的count行,count<0；

-- 前置条件
DROP TABLE IF EXISTS cur_test_86;
CREATE TABLE cur_test_86 (
    c_id INT,
    c_num INT,
    c_name VARCHAR(10),
    c_city VARCHAR(10),
    c_add VARCHAR(20)
);
INSERT INTO cur_test_86 VALUES
(1, 18, 'Allen', 'Beijing', 'AAAAABAAAAA'),
(2, 368, 'Bob', 'Shanghai', 'AAAAACAAAAA'),
(3, 59, 'Cathy', 'Shenzhen', 'AAAAADAAAAA'),
(4, 96, 'David', 'Suzhou', 'AAAAAEAAAAA'),
(5, 17, 'Edrwd', 'Fenghuang', 'AAAAAFAAAAA'),
(6, 253, 'Fendi', 'Changsha', 'AAAAAGAAAAA');

-- 初始位置,count<0
START TRANSACTION;
DECLARE cursor86_1 CURSOR FOR SELECT * FROM cur_test_86 ORDER BY c_id;
FETCH -1 FROM cursor86_1;
CLOSE cursor86_1;
COMMIT;

-- 移动游标到任意位置，count<0a
START TRANSACTION;
DECLARE cursor86_2 CURSOR FOR SELECT * FROM cur_test_86 ORDER BY c_id;
MOVE FORWARD 3 IN cursor86_2;
FETCH -2 FROM cursor86_2;
CLOSE cursor86_2;
COMMIT;

DROP TABLE cur_test_86;