-- @testpoint: Regress, Function, Storage_Indirect_Toast
-- @owner: huangwei
-- 创建表并插入数据，预期成功
CREATE TABLE indtoasttest (
    descr TEXT,
    cnt INT DEFAULT 0,
    f1 TEXT,
    f2 TEXT
);
INSERT INTO indtoasttest (descr, f1, f2) VALUES
('two-compressed', repeat('1234567890', 1000), repeat('1234567890', 1000)),
('two-toasted', repeat('1234567890', 30000), repeat('1234567890', 50000)),
('one-compressed,one-null', NULL, repeat('1234567890', 1000)),
('one-toasted,one-null', NULL, repeat('1234567890', 50000));