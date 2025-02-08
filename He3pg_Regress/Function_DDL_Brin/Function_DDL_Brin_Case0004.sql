-- @testpoint: Regress, Function, DDL_Brin
-- @owner: lidiankun

-- 测试用例 4: 验证 BRIN 索引的查询优化
-- Step 1: 准备查询条件
DO $x$
DECLARE
    r record;
    cond text;
    idx_ctids tid[];
    ss_ctids tid[];
    count int;
    plan_ok bool;
    plan_line text;
BEGIN
    FOR r IN SELECT colname, oper, typ, value[ordinality], matches[ordinality] FROM brinopers, unnest(op) WITH ORDINALITY AS oper LOOP
        -- Step 1.1: 准备查询条件
        IF r.value IS NULL THEN
            cond := format('%I %s %L', r.colname, r.oper, r.value);
        ELSE
            cond := format('%I %s %L::%s', r.colname, r.oper, r.value, r.typ);
        END IF;

        -- Step 1.2: 使用 BRIN 索引执行查询
        SET enable_seqscan = 0;
        SET enable_bitmapscan = 1;

        plan_ok := false;
        FOR plan_line IN EXECUTE format($y$EXPLAIN SELECT array_agg(ctid) FROM brintest WHERE %s $y$, cond) LOOP
            IF plan_line LIKE '%Bitmap Heap Scan on brintest%' THEN
                plan_ok := true;
            END IF;
        END LOOP;
        IF NOT plan_ok THEN
            RAISE WARNING 'did not get bitmap indexscan plan for %', r;
        END IF;

        EXECUTE format($y$SELECT array_agg(ctid) FROM brintest WHERE %s $y$, cond)
            INTO idx_ctids;

        -- Step 1.3: 使用顺序扫描执行查询
        SET enable_seqscan = 1;
        SET enable_bitmapscan = 0;

        plan_ok := false;
        FOR plan_line IN EXECUTE format($y$EXPLAIN SELECT array_agg(ctid) FROM brintest WHERE %s $y$, cond) LOOP
            IF plan_line LIKE '%Seq Scan on brintest%' THEN
                plan_ok := true;
            END IF;
        END LOOP;
        IF NOT plan_ok THEN
            RAISE WARNING 'did not get seqscan plan for %', r;
        END IF;

        EXECUTE format($y$SELECT array_agg(ctid) FROM brintest WHERE %s $y$, cond)
            INTO ss_ctids;

        -- Step 1.4: 验证查询结果是否一致
        count := array_length(idx_ctids, 1);

        IF NOT (count = array_length(ss_ctids, 1) AND
                idx_ctids @> ss_ctids AND
                idx_ctids <@ ss_ctids) THEN
            RAISE WARNING 'something not right in %: count %', r, count;
        END IF;

        -- Step 1.5: 验证匹配数量是否正确
        IF count != r.matches THEN
            RAISE WARNING 'unexpected number of results % for %', count, r;
        END IF;
    END LOOP;
END;
$x$;

-- Step 2: 重置查询计划器参数
RESET enable_seqscan;
RESET enable_bitmapscan;




