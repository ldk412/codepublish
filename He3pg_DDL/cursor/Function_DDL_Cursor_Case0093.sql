--  @owner: liangxiaohai
--  @testpoint:开启事务提取数据，参数为backward all ,从当前关联位置开始，抓取所有前面的行；

-- 前置条件
DROP TABLE IF EXISTS cur_test_93;
CREATE TABLE cur_test_93 (
    c_id INT,
    c_num INT,
    c_name VARCHAR(10),
    c_city VARCHAR(10),
    c_add VARCHAR(20)
);

INSERT INTO cur_test_93 VALUES
(1, 18, 'Allen', 'Beijing', 'AAAAABAAAAA'),
(2, 368, 'Bob', 'Shanghai', 'AAAAACAAAAA'),
(3, 59, 'Cathy', 'Shenzhen', 'AAAAADAAAAA'),
(4, 96, 'David', 'Suzhou', 'AAAAAEAAAAA'),
(5, 17, 'Edrwd', 'Fenghuang', 'AAAAAFAAAAA'),
(6, 253, 'Fendi', 'Changsha', 'AAAAAGAAAAA');

-- 初始位置，抓取所有之前的行
START TRANSACTION;
DECLARE cursor93_1 CURSOR FOR SELECT * FROM cur_test_93 ORDER BY c_id;
FETCH BACKWARD ALL FROM cursor93_1;  -- 从初始位置向后抓取所有行
CLOSE cursor93_1;
COMMIT;

-- 移动游标到任意位置，抓取所有之前的行
START TRANSACTION;
DECLARE cursor93_2 CURSOR FOR SELECT * FROM cur_test_93 ORDER BY c_id;
MOVE FORWARD 3 FROM cursor93_2;  -- 移动游标到第4行
FETCH BACKWARD ALL FROM cursor93_2;  -- 从当前位置向后抓取所有行
CLOSE cursor93_2;
COMMIT;

DROP TABLE cur_test_93;

