--  @owner: liangxiaohai
--  @testpoint:开启事务移动游标位置，参数为next，默认从当前关联位置开始，将游标移动到下一行；

-- 前置条件
DROP TABLE IF EXISTS cur_test_155;
CREATE TABLE cur_test_155 (
    c_id INT,
    c_num INT,
    c_name VARCHAR(10),
    c_city VARCHAR(10),
    c_add VARCHAR(20)
);

INSERT INTO cur_test_155 VALUES
(1, 18, 'Allen', 'Beijing', 'AAAAABAAAAA'),
(2, 368, 'Bob', 'Shanghai', 'AAAAACAAAAA'),
(3, 59, 'Cathy', 'Shenzhen', 'AAAAADAAAAA'),
(4, 96, 'David', 'Suzhou', 'AAAAAEAAAAA'),
(5, 17, 'Edrwd', 'Fenghuang', 'AAAAAFAAAAA'),
(6, 253, 'Fendi', 'Changsha', 'AAAAAGAAAAA');


BEGIN TRANSACTION;
DECLARE cursor155 CURSOR FOR SELECT * FROM cur_test_155 ORDER BY 1;
MOVE NEXT FROM cursor155;
FETCH FROM cursor155;
CLOSE cursor155;
COMMIT;
DROP TABLE cur_test_155;
