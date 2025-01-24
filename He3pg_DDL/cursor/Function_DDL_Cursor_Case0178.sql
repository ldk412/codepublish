--  @owner: liangxiaohai
--  @testpoint:游标声明在回滚保存点之前，前面打开了的游标在保存点里面，并且游标被一个FETCH命令影响，而这个保存点稍后回滚了，那么这个游标的位置仍然在FETCH让它指向的位置(也就是FETCH不会被回滚)。；

-- 前置条件
DROP TABLE IF EXISTS cur_test_178;
CREATE TABLE cur_test_178 (
    c_id INT,
    c_num INT,
    c_name VARCHAR(10),
    c_city VARCHAR(10),
    c_add VARCHAR(20)
);

INSERT INTO cur_test_178 VALUES
(1, 18, 'Allen', 'Beijing', 'AAAAABAAAAA'),
(2, 368, 'Bob', 'Shanghai', 'AAAAACAAAAA'),
(3, 59, 'Cathy', 'Shenzhen', 'AAAAADAAAAA'),
(4, 96, 'David', 'Suzhou', 'AAAAAEAAAAA'),
(5, 17, 'Edrwd', 'Fenghuang', 'AAAAAFAAAAA'),
(6, 253, 'Fendi', 'Changsha', 'AAAAAGAAAAA');

-- 定义游标，且在回滚保存点之前，在保存点里打开的游标被fetch影响
START TRANSACTION;
DECLARE cursor178 CURSOR FOR SELECT * FROM cur_test_178 ORDER BY 1;
SAVEPOINT cursor_savepoint;
FETCH 3 FROM cursor178; -- 提取前3行数据
-- 回滚保存点
ROLLBACK TO SAVEPOINT cursor_savepoint;
-- 再次提取数据，游标仍在上次fetch指向的位置
FETCH FROM cursor178; -- 应从第4行开始提取数据
RELEASE SAVEPOINT cursor_savepoint;
END;

DROP TABLE cur_test_178;