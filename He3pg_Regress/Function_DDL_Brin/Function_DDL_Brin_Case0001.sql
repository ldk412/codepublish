-- @testpoint: Regress, Function, DDL_Brin
-- @owner: lidiankun

-- 测试用例 1: 创建表并插入数据
-- Step 1: 创建表
DROP TABLE IF EXISTS brintest;
CREATE TABLE brintest (
    byteacol bytea,
    charcol "char",
    namecol name,
    int8col bigint,
    int2col smallint,
    int4col integer,
    textcol text,
    oidcol oid,
    tidcol tid,
    float4col real,
    float8col double precision,
    macaddrcol macaddr,
    inetcol inet,
    cidrcol cidr,
    bpcharcol character,
    datecol date,
    timecol time without time zone,
    timestampcol timestamp without time zone,
    timestamptzcol timestamp with time zone,
    intervalcol interval,
    timetzcol time with time zone,
    bitcol bit(10),
    varbitcol bit varying(16),
    numericcol numeric,
    uuidcol uuid,
    int4rangecol int4range,
    lsncol pg_lsn,
    boxcol box
) WITH (fillfactor=10);

-- Step 2: 插入测试数据
INSERT INTO brintest (
    byteacol, charcol, namecol, int8col, int2col, int4col, textcol, oidcol, tidcol,
    float4col, float8col, macaddrcol, inetcol, cidrcol, bpcharcol, datecol, timecol,
    timestampcol, timestamptzcol, intervalcol, timetzcol, bitcol, varbitcol, numericcol,
    uuidcol, int4rangecol, lsncol, boxcol
) VALUES
      (
          repeat('abc', 10)::bytea, -- byteacol
          'A'::"char", -- charcol
          'test_name'::name, -- namecol
          123456789012345::bigint, -- int8col
          123::smallint, -- int2col
          12345::integer, -- int4col
          'This is a test text column'::text, -- textcol
          12345::oid, -- oidcol
          '(123,456)'::tid, -- tidcol
          3.14159::real, -- float4col
          2.718281828459045::double precision, -- float8col
          '00:11:22:33:44:55'::macaddr, -- macaddrcol
          '192.168.1.1/24'::inet, -- inetcol
          '192.168.1.0/24'::cidr, -- cidrcol
          'A'::bpchar, -- bpcharcol
          '2023-04-01'::date, -- datecol
          '12:34:56'::time without time zone, -- timecol
          '2023-04-01 12:34:56'::timestamp without time zone, -- timestampcol
          '2023-04-01 12:34:56+08'::timestamp with time zone, -- timestamptzcol
          '1 day 12 hours 30 minutes'::interval, -- intervalcol
          '12:34:56+08'::time with time zone, -- timetzcol
          '1011101010'::bit(10), -- bitcol
          '1011101010111010'::bit varying(16), -- varbitcol
          12345.6789::numeric, -- numericcol
          '123e4567-e89b-12d3-a456-426614174000'::uuid, -- uuidcol
          int4range(100, 200), -- int4rangecol
          '0/1234'::pg_lsn, -- lsncol
          box(point(1,2), point(3,4)) -- boxcol
      ),
      (
          repeat('def', 10)::bytea, -- byteacol
          'B'::"char", -- charcol
          'another_name'::name, -- namecol
          987654321098765::bigint, -- int8col
          456::smallint, -- int2col
          65432::integer, -- int4col
          'Another test text column'::text, -- textcol
          65432::oid, -- oidcol
          '(456,789)'::tid, -- tidcol
          2.71828::real, -- float4col
          3.141592653589793::double precision, -- float8col
          'AA:BB:CC:DD:EE:FF'::macaddr, -- macaddrcol
          '192.168.2.1/24'::inet, -- inetcol
          '192.168.2.0/24'::cidr, -- cidrcol
          'B'::bpchar, -- bpcharcol
          '2023-04-02'::date, -- datecol
          '13:45:00'::time without time zone, -- timecol
          '2023-04-02 13:45:00'::timestamp without time zone, -- timestampcol
          '2023-04-02 13:45:00+08'::timestamp with time zone, -- timestamptzcol
          '2 days 1 hour 30 minutes'::interval, -- intervalcol
          '13:45:00+08'::time with time zone, -- timetzcol
          '0110101010'::bit(10), -- bitcol
          '0110101010111010'::bit varying(16), -- varbitcol
          98765.4321::numeric, -- numericcol
          '98765432-1234-5678-9abc-def012345678'::uuid, -- uuidcol
          int4range(200, 300), -- int4rangecol
          '1/2345'::pg_lsn, -- lsncol
          box(point(5,6), point(7,8)) -- boxcol
      );

-- Step 3: 插入额外的测试数据
INSERT INTO brintest (
    byteacol, charcol, namecol, int8col, int2col, int4col, textcol, oidcol, tidcol,
    float4col, float8col, macaddrcol, inetcol, cidrcol, bpcharcol, datecol, timecol,
    timestampcol, timestamptzcol, intervalcol, timetzcol, bitcol, varbitcol, numericcol,
    uuidcol, int4rangecol, lsncol, boxcol
) VALUES
      (
          repeat('ghi', 10)::bytea, -- byteacol
          'C'::"char", -- charcol
          'third_name'::name, -- namecol
          98765432109876543::bigint, -- int8col
          789::smallint, -- int2col
          98765::integer, -- int4col
          'Third test text column'::text, -- textcol
          98765::oid, -- oidcol
          '(789,1011)'::tid, -- tidcol
          1.41421::real, -- float4col
          1.7320508075688772::double precision, -- float8col
          'FF:EE:DD:CC:BB:AA'::macaddr, -- macaddrcol
          '192.168.3.1/24'::inet, -- inetcol
          '192.168.3.0/24'::cidr, -- cidrcol
          'C'::bpchar, -- bpcharcol
          '2023-04-03'::date, -- datecol
          '14:56:00'::time without time zone, -- timecol
          '2023-04-03 14:56:00'::timestamp without time zone, -- timestampcol
          '2023-04-03 14:56:00+08'::timestamp with time zone, -- timestamptzcol
          '3 days 2 hours 15 minutes'::interval, -- intervalcol
          '14:56:00+08'::time with time zone, -- timetzcol
          '1100101010'::bit(10), -- bitcol
          '1100101010111010'::bit varying(16), -- varbitcol
          98765.4321::numeric, -- numericcol
          '98765432-1234-5678-9abc-def012345678'::uuid, -- uuidcol
          int4range(300, 400), -- int4rangecol
          '2/3456'::pg_lsn, -- lsncol
          box(point(9,10), point(11,12)) -- boxcol
      ),
      (
          repeat('jkl', 10)::bytea, -- byteacol
          'D'::"char", -- charcol
          'fourth_name'::name, -- namecol
          87654321098765432::bigint, -- int8col
          101::smallint, -- int2col
          45678::integer, -- int4col
          'Fourth test text column'::text, -- textcol
          45678::oid, -- oidcol
          '(1011,1213)'::tid, -- tidcol
          1.61803::real, -- float4col
          2.23606797749979::double precision, -- float8col
          'AA:BB:11:22:33:44'::macaddr, -- macaddrcol
          '192.168.4.1/24'::inet, -- inetcol
          '192.168.4.0/24'::cidr, -- cidrcol
          'D'::bpchar, -- bpcharcol
          '2023-04-04'::date, -- datecol
          '15:00:00'::time without time zone, -- timecol
          '2023-04-04 15:00:00'::timestamp without time zone, -- timestampcol
          '2023-04-04 15:00:00+08'::timestamp with time zone, -- timestamptzcol
          '4 days 3 hours 45 minutes'::interval, -- intervalcol
          '15:00:00+08'::time with time zone, -- timetzcol
          '0011010101'::bit(10), -- bitcol
          '0011010101111010'::bit varying(16), -- varbitcol
          45678.9012::numeric, -- numericcol
          '45678901-2345-6789-abcd-ef0123456789'::uuid, -- uuidcol
          int4range(400, 500), -- int4rangecol
          '3/4567'::pg_lsn, -- lsncol
          box(point(13,14), point(15,16)) -- boxcol
      ),
      (
          repeat('mno', 10)::bytea, -- byteacol
          'E'::"char", -- charcol
          'fifth_name'::name, -- namecol
          76543210987654321::bigint, -- int8col
          202::smallint, -- int2col
          56789::integer, -- int4col
          'Fifth test text column'::text, -- textcol
          56789::oid, -- oidcol
          '(2021,2223)'::tid, -- tidcol
          1.23456::real, -- float4col
          1.414213562373095::double precision, -- float8col
          '55:66:77:88:99:AA'::macaddr, -- macaddrcol
          '192.168.5.1/24'::inet, -- inetcol
          '192.168.5.0/24'::cidr, -- cidrcol
          'E'::bpchar, -- bpcharcol
          '2023-04-05'::date, -- datecol
          '16:05:00'::time without time zone, -- timecol
          '2023-04-05 16:05:00'::timestamp without time zone, -- timestampcol
          '2023-04-05 16:05:00+08'::timestamp with time zone, -- timestamptzcol
          '5 days 4 hours 5 minutes'::interval, -- intervalcol
          '16:05:00+08'::time with time zone, -- timetzcol
          '1010101010'::bit(10), -- bitcol
          '1010101010111010'::bit varying(16), -- varbitcol
          56789.0123::numeric, -- numericcol
          '56789012-3456-789a-bcde-f01234567890'::uuid, -- uuidcol
          int4range(500, 600), -- int4rangecol
          '4/5678'::pg_lsn, -- lsncol
          box(point(17,18), point(19,20)) -- boxcol
      );




