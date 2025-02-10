-- @testpoint: Regress, Function, DML_Update
-- @owner: huangwei
-- 创建测试表 update_test
CREATE TABLE update_test (
    a   INT DEFAULT 10,
    b   INT,
    c   TEXT
);

-- 插入测试数据
INSERT INTO update_test VALUES (5, 10, 'foo');
INSERT INTO update_test(b, a) VALUES (15, 10);

-- 查询初始数据
SELECT * FROM update_test;

-- 更新操作：设置默认值
UPDATE update_test SET a = DEFAULT, b = DEFAULT;

-- 查询更新后的数据
SELECT * FROM update_test;

-- 预期结果：
-- 查询初始数据：
--  a  | b  |  c  
-- ----+----+-----
--   5 | 10 | foo
--  10 | 15 | 
-- (2 rows)
-- 查询更新后的数据：
--  a  | b |  c  
-- ----+---+-----
--  10 |   | foo
--  10 |   | 
-- (2 rows)