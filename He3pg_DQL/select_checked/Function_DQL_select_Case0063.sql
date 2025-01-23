
-- @testpoint: sql中包含制表符，正常执行
-- @owner: yuchen

--step1: 创建表; expect: 成功
create table t_dql_select_case071_1 (
    code character varying(12) not null,
    source_id numeric not null,
    source_account numeric not null,
    program_id character varying(12) not null,
    transaction_date timestamp without time zone not null,
    transaction_numeric numeric not null,
    value1 numeric not null,
    function1 numeric not null,
    indicator_1 character varying(1),
    indicator_2 character varying(1),
    comments_1 character varying(52),
    comments_2 character varying(52)
);

alter table t_dql_select_case071_1 add constraint t_dql_select_case071_1_pk primary key (code, source_id, source_account, program_id, transaction_date, transaction_numeric, value1, function1);

create table t_dql_select_case071_2 (
    code character varying(12),
    source_id numeric,
    source_account numeric,
    program_id character varying(12),
    transaction_date timestamp without time zone,
    transaction_numeric numeric,
    value1 numeric,
    function1 numeric,
    indicator character varying(1),
    comments character varying(50)
);

--step2: select 语句中包含制表符; expect: 成功
select b.code,
              b.source_id,
              b.source_account,
              b.program_id,
              b.transaction_date,
              b.transaction_numeric,
              b.value1,
              b.function1,
              b.indicator,
              b.comments
  from   t_dql_select_case071_2 b
  where  exists (select 1 from   t_dql_select_case071_1 m
                                      where  m.code               = b.code
                      and    m.source_id          = b.source_id
                      and    m.source_account     = b.source_account
                      and    m.program_id         = b.program_id
                      and    m.transaction_date   = b.transaction_date
                      and    m.transaction_numeric = b.transaction_numeric
                      and    m.value1             = b.value1
                      and    m.function1          = b.function1);

--step3: 清理表数据; expect: 成功
drop table t_dql_select_case071_1;
drop table t_dql_select_case071_2;
