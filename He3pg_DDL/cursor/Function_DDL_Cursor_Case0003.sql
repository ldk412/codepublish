--  @owner: liangxiaohai
--  @testpoint:cursor声明游标，以默认文本格式返回数据，成功；

--前置条件
DROP TABLE IF EXISTS cur_test_03;
CREATE TABLE cur_test_03 (
    c_id INT,
    c_num INT,
    c_name VARCHAR(10),
    c_city VARCHAR(10),
    c_add VARCHAR(20)
);

INSERT INTO cur_test_03 VALUES
(1, 18, 'Allen', 'Beijing', 'AAAAABAAAAA'),
(2, 368, 'Bob', 'Shanghai', 'AAAAACAAAAA'),
(3, 59, 'Cathy', 'Shenzhen', 'AAAAADAAAAA'),
(4, 96, 'David', 'Suzhou', 'AAAAAEAAAAA'),
(5, 17, 'Edrwd', 'Fenghuang', 'AAAAAFAAAAA'),
(6, 253, 'Fendi', 'Changsha', 'AAAAAGAAAAA');

START TRANSACTION;
DECLARE cursor3 CURSOR FOR SELECT * FROM cur_test_03 ORDER BY c_id;
FETCH NEXT FROM cursor3;
CLOSE cursor3;
COMMIT;

DROP TABLE cur_test_03;
