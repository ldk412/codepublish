-- @testpoint: Regress, Function, DML_copydml
-- @owner: xuhaixia 
-- 创建表，成功
CREATE TABLE copydml_test (id SERIAL, t TEXT);

-- 插入数据，成功
INSERT INTO copydml_test (t) VALUES ('a');
INSERT INTO copydml_test (t) VALUES ('b');
INSERT INTO copydml_test (t) VALUES ('c');
INSERT INTO copydml_test (t) VALUES ('d');
INSERT INTO copydml_test (t) VALUES ('e');