--  @owner: liangxiaohai
--  @testpoint:开启事务提取数据，游标在末尾位置，抓取下一行数据，提取为空


-- 前置条件
DROP TABLE IF EXISTS cur_test_97;
CREATE TABLE cur_test_97 (
    c_id INT,
    c_num INT,
    c_name VARCHAR(10),
    c_city VARCHAR(10),
    c_add VARCHAR(20)
);

INSERT INTO cur_test_97 VALUES
(1, 18, 'Allen', 'Beijing', 'AAAAABAAAAA'),
(2, 368, 'Bob', 'Shanghai', 'AAAAACAAAAA'),
(3, 59, 'Cathy', 'Shenzhen', 'AAAAADAAAAA'),
(4, 96, 'David', 'Suzhou', 'AAAAAEAAAAA'),
(5, 17, 'Edrwd', 'Fenghuang', 'AAAAAFAAAAA'),
(6, 253, 'Fendi', 'Changsha', 'AAAAAGAAAAA');

-- 移动游标到结果集末尾位置
START TRANSACTION;
DECLARE cursor97 CURSOR FOR SELECT * FROM cur_test_97;
MOVE LAST FROM cursor97;  -- 将游标移动到结果集的末尾
FETCH NEXT FROM cursor97;  -- 尝试抓取下一行数据，但不会返回任何数据
CLOSE cursor97;
COMMIT;

DROP TABLE cur_test_97;

