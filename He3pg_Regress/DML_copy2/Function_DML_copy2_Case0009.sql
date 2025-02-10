-- @testpoint: Regress, Function, DML_copy2
-- @owner: xuhaixia 
-- 创建临时表，成功
CREATE TEMP TABLE testnull(a int, b text);

-- 插入数据，成功
INSERT INTO testnull VALUES (1, E'\\0'), (NULL, NULL);

-- 测试非标准的 NULL 标记，成功
COPY testnull TO stdout WITH NULL AS E'\\0';

-- 使用非标准的 NULL 标记进行 COPY，成功
COPY testnull FROM stdin WITH NULL AS E'\\0';