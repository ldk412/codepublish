--  @owner: liangxiaohai
--  @testpoint:开启事务提取数据，参数为all，从当前关联位置开始，抓取所有剩余的行；

-- 前置条件
DROP TABLE IF EXISTS cur_test_88;
CREATE TABLE cur_test_88 (
    c_id INT,
    c_num INT,
    c_name VARCHAR(10),
    c_city VARCHAR(10),
    c_add VARCHAR(20)
);

INSERT INTO cur_test_88 VALUES
(1, 18, 'Allen', 'Beijing', 'AAAAABAAAAA'),
(2, 368, 'Bob', 'Shanghai', 'AAAAACAAAAA'),
(3, 59, 'Cathy', 'Shenzhen', 'AAAAADAAAAA'),
(4, 96, 'David', 'Suzhou', 'AAAAAEAAAAA'),
(5, 17, 'Edrwd', 'Fenghuang', 'AAAAAFAAAAA'),
(6, 253, 'Fendi', 'Changsha', 'AAAAAGAAAAA');

-- 初始位置，抓取所有剩余的行
START TRANSACTION;
DECLARE cursor88_1 CURSOR FOR SELECT * FROM cur_test_88 ORDER BY c_id;
FETCH ALL FROM cursor88_1;  -- 从初始位置抓取所有剩余的行
CLOSE cursor88_1;
COMMIT;

-- 移动游标到任意位置，抓取所有剩余的行
START TRANSACTION;
DECLARE cursor88_2 CURSOR FOR SELECT * FROM cur_test_88 ORDER BY c_id;
MOVE FORWARD 2 FROM cursor88_2;  -- 移动游标到第3行
FETCH ALL FROM cursor88_2;  -- 从当前位置抓取所有剩余的行
CLOSE cursor88_2;
COMMIT;

DROP TABLE cur_test_88;

