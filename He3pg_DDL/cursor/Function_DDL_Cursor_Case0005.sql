-- @owner: liangxiaohai
-- @testpoint: cursor声明游标，以默认方式（自动判断）检索数据行，参数设为scroll，合理报错；

--前置条件
DROP TABLE IF EXISTS cur_test_05;
CREATE TABLE cur_test_05 (
    c_id INT,
    c_num INT,
    c_name VARCHAR(10),
    c_city VARCHAR(10),
    c_add VARCHAR(20)
);

INSERT INTO cur_test_05 VALUES
(1, 18, 'Allen', 'Beijing', 'AAAAABAAAAA'),
(2, 368, 'Bob', 'Shanghai', 'AAAAACAAAAA'),
(3, 59, 'Cathy', 'Shenzhen', 'AAAAADAAAAA'),
(4, 96, 'David', 'Suzhou', 'AAAAAEAAAAA'),
(5, 17, 'Edrwd', 'Fenghuang', 'AAAAAFAAAAA'),
(6, 253, 'Fendi', 'Changsha', 'AAAAAGAAAAA');

START TRANSACTION;
DECLARE cursor5 CURSOR SCROLL FOR SELECT * FROM cur_test_05 ORDER BY c_id;
FETCH NEXT FROM cursor5;
CLOSE cursor5;
COMMIT;

DROP TABLE cur_test_05;

