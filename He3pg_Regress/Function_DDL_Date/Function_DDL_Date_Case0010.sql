-- @testpoint: Regress, Function, DDL_Date
-- @owner: lidiankun

--测试用例10: 测试INFINITY和-INFINTY。预期结果：成功
--Step1: 测试INFINITY和-INFINTY的比较
select 'infinity'::date, '-infinity'::date;
select 'infinity'::date > 'today'::date as t;
select '-infinity'::date < 'today'::date as t;
select isfinite('infinity'::date), isfinite('-infinity'::date), isfinite('today'::date);

--Step2: 测试从非有限日期/时间戳中提取字段

SELECT EXTRACT(HOUR FROM DATE '-infinity');     -- NULL
SELECT EXTRACT(HOUR FROM TIMESTAMP 'infinity');      -- NULL


--Step3: 测试从非有限日期/时间戳中提取所有可能的字段
SELECT EXTRACT(DAY FROM DATE 'infinity');    -- NULL
SELECT EXTRACT(MONTH FROM DATE 'infinity');    -- NULL
SELECT EXTRACT(QUARTER FROM DATE 'infinity');    -- NULL
SELECT EXTRACT(WEEK FROM DATE 'infinity');    -- NULL
SELECT EXTRACT(DOW FROM DATE 'infinity');    -- NULL
SELECT EXTRACT(ISODOW FROM DATE 'infinity');    -- NULL
SELECT EXTRACT(DOY FROM DATE 'infinity');    -- NULL


--Step4: 测试从非有限日期/时间戳中提取单调字段
SELECT EXTRACT(EPOCH FROM DATE 'infinity');         --  Infinity
SELECT EXTRACT(EPOCH FROM DATE '-infinity');        -- -Infinity
SELECT EXTRACT(EPOCH FROM TIMESTAMP 'infinity');  --  Infinity
SELECT EXTRACT(EPOCH FROM TIMESTAMP '-infinity'); -- -Infinity
SELECT EXTRACT(EPOCH FROM TIMESTAMPTZ 'infinity');  --  Infinity
SELECT EXTRACT(EPOCH FROM TIMESTAMPTZ '-infinity'); -- -Infinity

--Step5: 测试从非有限日期/时间戳中提取所有可能的单调字段
SELECT EXTRACT(YEAR FROM DATE 'infinity');    --  Infinity
SELECT EXTRACT(DECADE FROM DATE 'infinity');    --  Infinity
SELECT EXTRACT(CENTURY FROM DATE 'infinity');    --  Infinity
SELECT EXTRACT(MILLENNIUM FROM DATE 'infinity');    --  Infinity
SELECT EXTRACT(JULIAN FROM DATE 'infinity');    --  Infinity
SELECT EXTRACT(ISOYEAR FROM DATE 'infinity');    --  Infinity
SELECT EXTRACT(EPOCH FROM DATE 'infinity');    --  Infinity

