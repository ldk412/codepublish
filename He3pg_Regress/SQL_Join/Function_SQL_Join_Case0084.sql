-- @testpoint: Regress, Function, SQL_Join, 横向连接测试
-- @owner: sunhuiying

-- Step 1: 创建临时表 tenk1、int4_tbl、text_tbl 和 uniquetbl
CREATE TEMP TABLE tenk1 (
                            unique2 INT,
                            ten INT,
                            stringu2 TEXT,
                            string4 TEXT
);
CREATE TEMP TABLE int4_tbl (f1 INT);
CREATE TEMP TABLE text_tbl (f1 TEXT);
CREATE TEMP TABLE uniquetbl (f1 TEXT);

-- Step 2: 插入测试数据
INSERT INTO tenk1 VALUES (9998, 0, 'doh!', 'abc'), (1, 0, 'abc', 'def'), (2, 1, 'def', 'ghi');
INSERT INTO int4_tbl VALUES (1), (2), (3);
INSERT INTO text_tbl VALUES ('doh!'), ('abc'), ('def');
INSERT INTO uniquetbl VALUES ('abc'), ('def'), ('ghi');

-- Step 3: 查询数据
SELECT t0.*
FROM text_tbl t0
         LEFT JOIN (
    SELECT
        CASE
            WHEN t1.ten = 0 THEN 'doh!'::TEXT
            ELSE NULL::TEXT
            END AS case1,
        t1.stringu2
    FROM tenk1 t1
             JOIN int4_tbl i4 ON i4.f1 = t1.unique2
             LEFT JOIN uniquetbl u1 ON u1.f1 = t1.string4
) ss ON t0.f1 = ss.case1
WHERE ss.stringu2 !~* ss.case1;

-- Step 4: 清理临时表
DROP TABLE tenk1;
DROP TABLE int4_tbl;
DROP TABLE text_tbl;
DROP TABLE uniquetbl;