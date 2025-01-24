--  @owner: liangxiaohai
--  @testpoint:开启事务移动游标位置，初始位置为末尾，移动游标到后边的一行；

-- 前置条件
DROP TABLE IF EXISTS cur_test_174;
CREATE TABLE cur_test_174 (
    c_id INT,
    c_num INT,
    c_name VARCHAR(10),
    c_city VARCHAR(10),
    c_add VARCHAR(20)
);

INSERT INTO cur_test_174 VALUES
(1, 18, 'Allen', 'Beijing', 'AAAAABAAAAA'),
(2, 368, 'Bob', 'Shanghai', 'AAAAACAAAAA'),
(3, 59, 'Cathy', 'Shenzhen', 'AAAAADAAAAA'),
(4, 96, 'David', 'Suzhou', 'AAAAAEAAAAA'),
(5, 17, 'Edrwd', 'Fenghuang', 'AAAAAFAAAAA'),
(6, 253, 'Fendi', 'Changsha', 'AAAAAGAAAAA');

-- 末尾位置，移动游标到后边的一行，提取上一行数据
START TRANSACTION;
DECLARE cursor174 CURSOR FOR SELECT * FROM cur_test_174 ORDER BY 1;
MOVE LAST IN cursor174; -- 移动到最后一行
MOVE NEXT IN cursor174; -- 移动到最后一行的下一行（此时游标位置无效）
FETCH PRIOR FROM cursor174; -- 提取上一行数据（即最后一行的数据）
CLOSE cursor174;
COMMIT;

DROP TABLE cur_test_174;
