--  @owner: liangxiaohai
--  @testpoint:不开启事务，声明游标,合理报错(游标应该被用在事务块中)；

-- 前置条件
DROP TABLE IF EXISTS cur_test_186;
CREATE TABLE cur_test_186 (
    c_id INT,
    c_num INT,
    c_name VARCHAR(10),
    c_city VARCHAR(10),
    c_add VARCHAR(20)
);

INSERT INTO cur_test_186 VALUES
(1, 18, 'Allen', 'Beijing', 'AAAAABAAAAA'),
(2, 368, 'Bob', 'Shanghai', 'AAAAACAAAAA'),
(3, 59, 'Cathy', 'Shenzhen', 'AAAAADAAAAA'),
(4, 96, 'David', 'Suzhou', 'AAAAAEAAAAA'),
(5, 17, 'Edrwd', 'Fenghuang', 'AAAAAFAAAAA'),
(6, 253, 'Fendi', 'Changsha', 'AAAAAGAAAAA');

-- 不开启事务，以 cursor 方式声明游标，合理报错
DECLARE cursor_186 CURSOR FOR SELECT * FROM cur_test_186 ORDER BY 1;
FETCH FROM cursor_186;
CLOSE cursor_186;

DROP TABLE cur_test_186;

