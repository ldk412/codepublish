--  @owner: liangxiaohai
-- @testpoint:结合存储过程，显式游标，定义静态游标，提取不同名游标，合理报错；

-- 前置条件
DROP TABLE IF EXISTS cur_test_105;
CREATE TABLE cur_test_105 (
    c_id INT,
    c_num INT,
    c_name VARCHAR(10),
    c_city VARCHAR(10),
    c_add VARCHAR(20)
);
INSERT INTO cur_test_105 VALUES
(1, 18, 'Allen', 'Beijing', 'AAAAABAAAAA'),
(2, 368, 'Bob', 'Shanghai', 'AAAAACAAAAA'),
(3, 59, 'Cathy', 'Shenzhen', 'AAAAADAAAAA'),
(4, 96, 'David', 'Suzhou', 'AAAAAEAAAAA'),
(5, 17, 'Edrwd', 'Fenghuang', 'AAAAAFAAAAA'),
(6, 253, 'Fendi', 'Changsha', 'AAAAAGAAAAA');

-- 开启事务，定义一个外部游标
BEGIN;  -- PostgreSQL 中使用 BEGIN 开启事务
DECLARE c105 CURSOR FOR SELECT * FROM cur_test_105;

-- 创建存储过程，显式游标的使用，提取外部不同名游标；
DROP PROCEDURE IF EXISTS cursor_ftest_105;
CREATE OR REPLACE PROCEDURE cursor_ftest_105()
LANGUAGE plpgsql
AS $$
DECLARE
    fet_name VARCHAR(10);
BEGIN
    -- 尝试打开游标 c105，报错
    OPEN c105;
    FETCH c105 INTO fet_name;
    RAISE INFO 'fetch results:%', fet_name;
    CLOSE c105;
END;
$$;

-- 提交事务
COMMIT;

-- 调用存储过程
CALL cursor_ftest_105();

-- 清理环境
DROP TABLE cur_test_105;
DROP PROCEDURE cursor_ftest_105;