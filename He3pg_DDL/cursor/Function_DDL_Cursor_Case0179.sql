--  @owner: liangxiaohai
--  @testpoint:游标声明在回滚保存点之后，游标位置不受保存点的影响；

-- 前置条件
DROP TABLE IF EXISTS cur_test_179;
CREATE TABLE cur_test_179 (
    c_id INT,
    c_num INT,
    c_name VARCHAR(10),
    c_city VARCHAR(10),
    c_add VARCHAR(20)
);

INSERT INTO cur_test_179 VALUES
(1, 18, 'Allen', 'Beijing', 'AAAAABAAAAA'),
(2, 368, 'Bob', 'Shanghai', 'AAAAACAAAAA'),
(3, 59, 'Cathy', 'Shenzhen', 'AAAAADAAAAA'),
(4, 96, 'David', 'Suzhou', 'AAAAAEAAAAA'),
(5, 17, 'Edrwd', 'Fenghuang', 'AAAAAFAAAAA'),
(6, 253, 'Fendi', 'Changsha', 'AAAAAGAAAAA');

-- 定义游标，且在回滚保存点之后，游标位置不受之前保存点的影响
START TRANSACTION;
SAVEPOINT cursor_savepoint1;
-- 回滚保存点
ROLLBACK TO SAVEPOINT cursor_savepoint1;

-- 定义游标，且在回滚保存点之后，游标位置不受之前保存点的影响
DECLARE cursor179 CURSOR FOR SELECT * FROM cur_test_179 ORDER BY 1;
SAVEPOINT cursor_savepoint2;
FETCH 2 FROM cursor179; -- 提取前2行数据
ROLLBACK TO SAVEPOINT cursor_savepoint2; -- 回滚到保存点2
FETCH 1 FROM cursor179; -- 再次提取数据，游标位置应从第3行开始
RELEASE SAVEPOINT cursor_savepoint1; -- 释放保存点1
END;

DROP TABLE cur_test_179;
