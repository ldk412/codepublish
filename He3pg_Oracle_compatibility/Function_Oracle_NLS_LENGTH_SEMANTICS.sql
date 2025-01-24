-- @testpoint: NLS_LENGTH_SEMANTICS关键字，合理报错
-- @owner: fanfada

set compatible_mode to oracle;
show compatible_mode;

drop table if exists nls_test;
CREATE TABLE nls_test (
    id SERIAL PRIMARY KEY,
    name VARCHAR(50) NOT NULL,
    age INTEGER,
    created_at TIMESTAMP DEFAULT NOW(),
    data JSONB,
    flag Boolean,
    a char(5)
);

SET NLS_LENGTH_SEMANTICS TO BYTE;
SHOW NLS_LENGTH_SEMANTICS;

-- 合理报错
INSERT INTO nls_test(name,age,data,flag,a) VALUES ('fada',18,'{"name": "Alice"}',true, '大漠孤烟直');
SET NLS_LENGTH_SEMANTICS TO CHAR;
SHOW NLS_LENGTH_SEMANTICS;

-- 合理报错
INSERT INTO nls_test(name,age,data,flag,a) VALUES ('fada',18,'{"name": "Alice"}',true, '大漠孤烟直');
SET nls_length_semantics TO OTHER;

DROP TABLE IF EXISTS nls_test;
set compatible_mode to pg;
