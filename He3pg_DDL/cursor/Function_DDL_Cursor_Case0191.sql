--  @owner: liangxiaohai
-- @testpoint: 创建列存表，开启事务声明游标

-- 前置条件
DROP TABLE IF EXISTS cur_test_191;
CREATE TABLE cur_test_191 (
    c_id INT,
    c_num INT,
    c_name VARCHAR(10),
    c_city VARCHAR(10),
    c_add VARCHAR(20)
);

INSERT INTO cur_test_191 VALUES
(1, 18, 'Allen', 'Beijing', 'AAAAABAAAAA'),
(2, 368, 'Bob', 'Shanghai', 'AAAAACAAAAA'),
(3, 59, 'Cathy', 'Shenzhen', 'AAAAADAAAAA'),
(4, 96, 'David', 'Suzhou', 'AAAAAEAAAAA'),
(5, 17, 'Edrwd', 'Fenghuang', 'AAAAAFAAAAA'),
(6, 253, 'Fendi', 'Changsha', 'AAAAAGAAAAA');


BEGIN;
DECLARE cursor_191_1 CURSOR FOR SELECT * FROM cur_test_191 ORDER BY 1;
FETCH RELATIVE -2 FROM cursor_191_1;
CLOSE cursor_191_1;
COMMIT;

BEGIN;
DECLARE cursor_191_2 CURSOR FOR SELECT * FROM cur_test_191 ORDER BY 1;
MOVE 3 FROM cursor_191_2;
FETCH RELATIVE -2 FROM cursor_191_2;
CLOSE cursor_191_2;
COMMIT;

DROP TABLE cur_test_191;
