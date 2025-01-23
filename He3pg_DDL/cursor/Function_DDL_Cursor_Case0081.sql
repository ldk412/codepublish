--  @owner: liangxiaohai
--  @testpoint:开启事务提取数据，参数为relative count(count>0)，从当前关联位置开始，抓取后面的第count行；

-- 前置条件
DROP TABLE IF EXISTS cur_test_81;
CREATE TABLE cur_test_81 (
    c_id INT,
    c_num INT,
    c_name VARCHAR(10),
    c_city VARCHAR(10),
    c_add VARCHAR(20)
);
INSERT INTO cur_test_81 VALUES
(1, 18, 'Allen', 'Beijing', 'AAAAABAAAAA'),
(2, 368, 'Bob', 'Shanghai', 'AAAAACAAAAA'),
(3, 59, 'Cathy', 'Shenzhen', 'AAAAADAAAAA'),
(4, 96, 'David', 'Suzhou', 'AAAAAEAAAAA'),
(5, 17, 'Edrwd', 'Fenghuang', 'AAAAAFAAAAA'),
(6, 253, 'Fendi', 'Changsha', 'AAAAAGAAAAA');

-- 初始位置
START TRANSACTION;
DECLARE cursor81_1 CURSOR FOR SELECT * FROM cur_test_81 ORDER BY c_id;
FETCH RELATIVE 2 FROM cursor81_1;
CLOSE cursor81_1;
COMMIT;

-- 游标 move 到任意位置，count>0
START TRANSACTION;
DECLARE cursor81_2 CURSOR FOR SELECT * FROM cur_test_81 ORDER BY c_id;
MOVE FORWARD 3 IN cursor81_2;
FETCH RELATIVE 3 FROM cursor81_2;
CLOSE cursor81_2;
COMMIT;

DROP TABLE cur_test_81;
