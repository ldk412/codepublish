--  @owner: liangxiaohai
--  @testpoint:开启事务移动游标位置，参数为null，默认从当前关联位置开始，将游标移动到下一行；

-- 前置条件
DROP TABLE IF EXISTS cur_test_154;
CREATE TABLE cur_test_154 (
    c_id INT,
    c_num INT,
    c_name VARCHAR(10),
    c_city VARCHAR(10),
    c_add VARCHAR(20)
);

INSERT INTO cur_test_154 VALUES
(1, 18, 'Allen', 'Beijing', 'AAAAABAAAAA'),
(2, 368, 'Bob', 'Shanghai', 'AAAAACAAAAA'),
(3, 59, 'Cathy', 'Shenzhen', 'AAAAADAAAAA'),
(4, 96, 'David', 'Suzhou', 'AAAAAEAAAAA'),
(5, 17, 'Edrwd', 'Fenghuang', 'AAAAAFAAAAA'),
(6, 253, 'Fendi', 'Changsha', 'AAAAAGAAAAA');

-- 开启事务，移动游标位置，参数为null，默认从当前关联位置开始，将游标移动到下一行
BEGIN TRANSACTION;

-- 声明游标
DECLARE cursor154 CURSOR FOR SELECT * FROM cur_test_154 ORDER BY 1;

-- 移动游标到下一行（默认从当前位置开始）
MOVE FORWARD 1 FROM cursor154;

-- 提取下一行数据
FETCH FROM cursor154;

-- 关闭游标
CLOSE cursor154;

COMMIT;

-- 清理环境
DROP TABLE cur_test_154;

