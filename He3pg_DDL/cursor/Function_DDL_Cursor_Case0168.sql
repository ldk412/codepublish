--  @owner: liangxiaohai
--  @testpoint:开启事务移动游标位置，参数为backward count（count>0），从当前关联位置开始，移动游标到前边的count行；

-- 前置条件
DROP TABLE IF EXISTS cur_test_168;
CREATE TABLE cur_test_168 (
    c_id INT,
    c_num INT,
    c_name VARCHAR(10),
    c_city VARCHAR(10),
    c_add VARCHAR(20)
);

INSERT INTO cur_test_168 VALUES
(1, 18, 'Allen', 'Beijing', 'AAAAABAAAAA'),
(2, 368, 'Bob', 'Shanghai', 'AAAAACAAAAA'),
(3, 59, 'Cathy', 'Shenzhen', 'AAAAADAAAAA'),
(4, 96, 'David', 'Suzhou', 'AAAAAEAAAAA'),
(5, 17, 'Edrwd', 'Fenghuang', 'AAAAAFAAAAA'),
(6, 253, 'Fendi', 'Changsha', 'AAAAAGAAAAA');

-- 初始位置，移动游标到前边的第count行（count>0），提取下一行数据
START TRANSACTION;
DECLARE cursor168_1 CURSOR FOR SELECT * FROM cur_test_168 ORDER BY 1;
MOVE BACKWARD 2 IN cursor168_1; -- 向后移动2行
FETCH FROM cursor168_1; -- 提取当前行数据
CLOSE cursor168_1;
COMMIT;

-- 游标在任意位置，移动游标到前边的第count行（count>0），提取下一行数据
START TRANSACTION;
DECLARE cursor168_2 CURSOR FOR SELECT * FROM cur_test_168 ORDER BY 1;
MOVE 5 IN cursor168_2; -- 移动到第5行
MOVE BACKWARD 2 IN cursor168_2; -- 向后移动2行
FETCH FROM cursor168_2; -- 提取当前行数据
CLOSE cursor168_2;
COMMIT;

DROP TABLE cur_test_168;
