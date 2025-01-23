--  @owner: liangxiaohai
--  @testpoint:cursor声明游标，同一事务中定义多个不同名游标；


--前置条件
DROP TABLE IF EXISTS cur_test_31;
CREATE TABLE cur_test_31 (
    c_id INT,
    c_num INT,
    c_name VARCHAR(10),
    c_city VARCHAR(10),
    c_add VARCHAR(20)
);

INSERT INTO cur_test_31 VALUES
(1, 18, 'Allen', 'Beijing', 'AAAAABAAAAA'),
(2, 368, 'Bob', 'Shanghai', 'AAAAACAAAAA'),
(3, 59, 'Cathy', 'Shenzhen', 'AAAAADAAAAA'),
(4, 96, 'David', 'Suzhou', 'AAAAAEAAAAA'),
(5, 17, 'Edrwd', 'Fenghuang', 'AAAAAFAAAAA'),
(6, 253, 'Fendi', 'Changsha', 'AAAAAGAAAAA');

START TRANSACTION;
DECLARE cursor31_1 CURSOR FOR SELECT * FROM cur_test_31 ORDER BY c_id;
DECLARE cursor31_2 CURSOR FOR SELECT * FROM cur_test_31 ORDER BY c_id;
DECLARE cursor31_3 CURSOR FOR SELECT * FROM cur_test_31 ORDER BY c_id;
FETCH FROM cursor31_1;
FETCH FROM cursor31_2;
FETCH FROM cursor31_3;
CLOSE cursor31_1;
CLOSE cursor31_2;
CLOSE cursor31_3;
COMMIT;

DROP TABLE cur_test_31;