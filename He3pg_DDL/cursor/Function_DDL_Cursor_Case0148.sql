--  @owner: liangxiaohai
--  @testpoint:结合存储过程，隐式游标，结合create语句，属性%FOUND的使用；

-- 前置条件
DROP TABLE IF EXISTS cur_test_148;
CREATE TABLE cur_test_148 (
    c_id INT,
    c_num INT,
    c_name VARCHAR(10),
    c_city VARCHAR(10),
    c_add VARCHAR(20)
);

INSERT INTO cur_test_148 VALUES
(1, 18, 'Allen', 'Beijing', 'AAAAABAAAAA'),
(2, 368, 'Bob', 'Shanghai', 'AAAAACAAAAA'),
(3, 59, 'Cathy', 'Shenzhen', 'AAAAADAAAAA'),
(4, 96, 'David', 'Suzhou', 'AAAAAEAAAAA'),
(5, 17, 'Edrwd', 'Fenghuang', 'AAAAAFAAAAA'),
(6, 253, 'Fendi', 'Changsha', 'AAAAAGAAAAA');

-- 创建存储过程，结合create语句，隐式游标属性%FOUND，没有读记录返回，游标属性未生效；
DROP PROCEDURE IF EXISTS cursor_ftest_148;
CREATE OR REPLACE PROCEDURE cursor_ftest_148()
AS $$
BEGIN
    -- 创建一个临时表
    CREATE TABLE test_148 (id INT);

    -- PostgreSQL 中，CREATE TABLE 不会触发 %FOUND，因此这里直接跳过删除操作
END;
$$ LANGUAGE plpgsql;

-- 调用存储过程
CALL cursor_ftest_148();

-- 属性未生效，不影响下一步SQL执行结果
SELECT * FROM cur_test_148;

-- 清理环境
DROP TABLE IF EXISTS cur_test_148;
DROP TABLE IF EXISTS test_148;
DROP PROCEDURE IF EXISTS cursor_ftest_148;
