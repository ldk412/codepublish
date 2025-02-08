-- @testpoint: Regress, Function, DDL_Brin
-- @owner: lidiankun

-- 测试用例 3: 创建辅助表并插入数据
-- Step 1: 创建辅助表
CREATE TABLE brinopers (
    colname name,
    typ text,
    op text[],
    value text[],
    matches int[],
    check (cardinality(op) = cardinality(value)),
    check (cardinality(op) = cardinality(matches))
);

-- Step 2: 插入测试数据
INSERT INTO brinopers VALUES
    ('byteacol', 'bytea', '{>, >=, =, <=, <}', '{AAAAAA, AAAAAA, BNAAAABNAAAABNAAAABNAAAABNAAAABNAAAABNAAAABNAAAA, ZZZZZZ, ZZZZZZ}', '{100, 100, 1, 100, 100}'),
    ('charcol', '"char"', '{>, >=, =, <=, <}', '{A, A, M, Z, Z}', '{97, 100, 6, 100, 98}'),
    ('namecol', 'name', '{>, >=, =, <=, <}', '{AAAAAA, AAAAAA, MAAAAA, ZZAAAA, ZZAAAA}', '{100, 100, 2, 100, 100}')
    -- 省略其他插入语句，可根据需要补充完整
    ;




