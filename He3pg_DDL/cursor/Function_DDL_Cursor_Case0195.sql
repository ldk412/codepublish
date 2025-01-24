--  @owner: liangxiaohai
--  @testpoint:创建列存表，开启事务声明游标,正向抓取数据，参数为all；

-- 前置条件
DROP TABLE IF EXISTS cur_test_195;
CREATE TABLE cur_test_195 (
    c_id INT,
    c_num INT,
    c_name VARCHAR(10),
    c_city VARCHAR(10),
    c_add VARCHAR(20)
);

INSERT INTO cur_test_195 VALUES
(1, 18, 'Allen', 'Beijing', 'AAAAABAAAAA'),
(2, 368, 'Bob', 'Shanghai', 'AAAAACAAAAA'),
(3, 59, 'Cathy', 'Shenzhen', 'AAAAADAAAAA'),
(4, 96, 'David', 'Suzhou', 'AAAAAEAAAAA'),
(5, 17, 'Edrwd', 'Fenghuang', 'AAAAAFAAAAA'),
(6, 253, 'Fendi', 'Changsha', 'AAAAAGAAAAA');

-- 开启事务，声明游标，游标在初始位置，从当前关联位置开始提取所有剩余的行数据
BEGIN;
DECLARE cursor_195_1 CURSOR FOR SELECT * FROM cur_test_195 ORDER BY 1;
FETCH ALL FROM cursor_195_1;
CLOSE cursor_195_1;
COMMIT;

-- 开启事务，声明游标，移动游标到任意位置，从当前关联位置开始提取所有剩余的行数据
BEGIN;
DECLARE cursor_195_2 CURSOR FOR SELECT * FROM cur_test_195 ORDER BY 1;
MOVE 3 FROM cursor_195_2;
FETCH ALL FROM cursor_195_2;
CLOSE cursor_195_2;
COMMIT;

DROP TABLE cur_test_195;
