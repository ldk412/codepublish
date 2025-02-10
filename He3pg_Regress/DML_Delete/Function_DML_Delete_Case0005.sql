-- @testpoint: Regress, Function, DML_Delete, 清理表 delete_test
-- @owner: sunhuiying 
--step1：创建表 delete_test 并插入数据；expect：成功
CREATE TABLE delete_test (
    id SERIAL PRIMARY KEY,
    a INT,
    b text
);
INSERT INTO delete_test (a) VALUES (10);
INSERT INTO delete_test (a, b) VALUES (50, repeat('x', 10000));
INSERT INTO delete_test (a) VALUES (100);

--step2：清理表 delete_test；expect：成功，表被删除
DROP TABLE delete_test;

--step3：验证表是否被删除；expect：失败，表不存在
SELECT * FROM delete_test;