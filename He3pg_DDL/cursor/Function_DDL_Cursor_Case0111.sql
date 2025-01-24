--  @owner: liangxiaohai
--  @testpoint:结合存储过程，显式游标，定义动态游标，提取外部不同名游标，合理报错；

-- 前置条件
DROP TABLE IF EXISTS cur_test_111;
CREATE TABLE cur_test_111 (
    c_id INT,
    c_num INT,
    c_name VARCHAR(10),
    c_city VARCHAR(10),
    c_add VARCHAR(20)
);
INSERT INTO cur_test_111 VALUES
(1, 18, 'Allen', 'Beijing', 'AAAAABAAAAA'),
(2, 368, 'Bob', 'Shanghai', 'AAAAACAAAAA'),
(3, 59, 'Cathy', 'Shenzhen', 'AAAAADAAAAA'),
(4, 96, 'David', 'Suzhou', 'AAAAAEAAAAA'),
(5, 17, 'Edrwd', 'Fenghuang', 'AAAAAFAAAAA'),
(6, 253, 'Fendi', 'Changsha', 'AAAAAGAAAAA');

-- 开启事务，定义一个外部游标
BEGIN;
DECLARE c111 CURSOR FOR SELECT * FROM cur_test_111;

-- 创建存储过程，显式游标的使用，提取外部不同名游标；
DROP PROCEDURE IF EXISTS cursor_ftest_111;
CREATE OR REPLACE PROCEDURE cursor_ftest_111()
LANGUAGE plpgsql
AS $$
DECLARE
    fet_add VARCHAR(20);
BEGIN
    -- 尝试在存储过程中操作外部定义的游标
    FETCH c111 INTO fet_add; -- 这里会报错，因为外部游标无法在存储过程中直接使用
    RAISE INFO 'fetch results:%', fet_add;
END;
$$;

-- 提交事务
COMMIT;

-- 调用存储过程
CALL cursor_ftest_111();

-- 清理环境
DROP TABLE cur_test_111;
DROP PROCEDURE cursor_ftest_111;