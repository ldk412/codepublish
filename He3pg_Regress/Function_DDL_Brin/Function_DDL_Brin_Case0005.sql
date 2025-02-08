-- @testpoint: Regress, Function, DDL_Brin
-- @owner: lidiankun

-- 测试用例 5: 测试 BRIN 索引的维护功能
-- Step 1: 插入额外数据并强制总结化
INSERT INTO brintest (
    byteacol, charcol, namecol, int8col, int2col, int4col, textcol, oidcol, tidcol,
    float4col, float8col, macaddrcol, inetcol, cidrcol, bpcharcol, datecol, timecol,
    timestampcol, timestamptzcol, intervalcol, timetzcol, bitcol, varbitcol, numericcol,
    uuidcol, int4rangecol, lsncol, boxcol
) VALUES
      (
          repeat('pqr', 10)::bytea, -- byteacol
          'F'::"char", -- charcol
          'sixth_name'::name, -- namecol
          65432109876543210::bigint, -- int8col
          303::smallint, -- int2col
          67890::integer, -- int4col
          'Sixth test text column'::text, -- textcol
          67890::oid, -- oidcol
          '(3031,3233)'::tid, -- tidcol
          1.73205::real, -- float4col
          1.4142135623730951::double precision, -- float8col
          '00:11:22:33:44:66'::macaddr, -- macaddrcol
          '192.168.6.1/24'::inet, -- inetcol
          '192.168.6.0/24'::cidr, -- cidrcol
          'F'::bpchar, -- bpcharcol
          '2023-04-06'::date, -- datecol
          '17:15:00'::time without time zone, -- timecol
          '2023-04-06 17:15:00'::timestamp without time zone, -- timestampcol
          '2023-04-06 17:15:00+08'::timestamp with time zone, -- timestamptzcol
          '6 days 5 hours 30 minutes'::interval, -- intervalcol
          '17:15:00+08'::time with time zone, -- timetzcol
          '0110101010'::bit(10), -- bitcol
          '0110101010111010'::bit varying(16), -- varbitcol
          67890.1234::numeric, -- numericcol
          '67890123-4567-89ab-cdef-012345678901'::uuid, -- uuidcol
          int4range(600, 700), -- int4rangecol
          '5/6789'::pg_lsn, -- lsncol
          box(point(21,22), point(23,24)) -- boxcol
      ),
      (
          repeat('stu', 10)::bytea, -- byteacol
          'G'::"char", -- charcol
          'seventh_name'::name, -- namecol
          54321098765432109::bigint, -- int8col
          404::smallint, -- int2col
          78901::integer, -- int4col
          'Seventh test text column'::text, -- textcol
          78901::oid, -- oidcol
          '(4041,4243)'::tid, -- tidcol
          2.71828::real, -- float4col
          3.141592653589793::double precision, -- float8col
          'AA:BB:CC:DD:EE:77'::macaddr, -- macaddrcol
          '192.168.7.1/24'::inet, -- inetcol
          '192.168.7.0/24'::cidr, -- cidrcol
          'G'::bpchar, -- bpcharcol
          '2023-04-07'::date, -- datecol
          '18:20:00'::time without time zone, -- timecol
          '2023-04-07 18:20:00'::timestamp without time zone, -- timestampcol
          '2023-04-07 18:20:00+08'::timestamp with time zone, -- timestamptzcol
          '7 days 6 hours 40 minutes'::interval, -- intervalcol
          '18:20:00+08'::time with time zone, -- timetzcol
          '1010101010'::bit(10), -- bitcol
          '1010101010111010'::bit varying(16), -- varbitcol
          78901.2345::numeric, -- numericcol
          '78901234-5678-9abc-def0-123456789012'::uuid, -- uuidcol
          int4range(700, 800), -- int4rangecol
          '6/7890'::pg_lsn, -- lsncol
          box(point(25,26), point(27,28)) -- boxcol
      );

-- Step 2: 强制总结化
SELECT brin_desummarize_range('brinidx', 0);
VACUUM brintest;

-- Step 3: 测试 brin_desummarize_range

SELECT brin_desummarize_range('brinidx', 0);
SELECT brin_desummarize_range('brinidx', 0);
SELECT brin_desummarize_range('brinidx', 100000000);




