--  @owner: liangxiaohai
--  @testpoint:开启事务提取数据，参数为prior，从当前关联位置开始抓取上一行；

--前置条件
-- 前置条件
DROP TABLE IF EXISTS cur_test_74;
CREATE TABLE cur_test_74 (
    c_id INT,
    c_num INT,
    c_name VARCHAR(10),
    c_city VARCHAR(10),
    c_add VARCHAR(20)
);

INSERT INTO cur_test_74 VALUES
(1, 18, 'Allen', 'Beijing', 'AAAAABAAAAA'),
(2, 368, 'Bob', 'Shanghai', 'AAAAACAAAAA'),
(3, 59, 'Cathy', 'Shenzhen', 'AAAAADAAAAA'),
(4, 96, 'David', 'Suzhou', 'AAAAAEAAAAA'),
(5, 17, 'Edrwd', 'Fenghuang', 'AAAAAFAAAAA'),
(6, 253, 'Fendi', 'Changsha', 'AAAAAGAAAAA');

-- 默认初始位置为起始，提取数据为空
START TRANSACTION;
DECLARE cursor74_1 CURSOR  FOR SELECT * FROM cur_test_74 ORDER BY c_id;
FETCH PRIOR FROM cursor74_1;  
CLOSE cursor74_1;
COMMIT;

-- 移动游标位置，提取上行数据
START TRANSACTION;
DECLARE cursor74_2 CURSOR  FOR SELECT * FROM cur_test_74 ORDER BY c_id;
MOVE FORWARD 3 FROM cursor74_2;  
FETCH PRIOR FROM cursor74_2;  
CLOSE cursor74_2;
COMMIT;

DROP TABLE cur_test_74;
