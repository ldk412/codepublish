-- @testpoint: Regress, Function, Subselect
-- @owner: zhangwenlin 
-- 测试规则重写器的行为，成功
CREATE TEMP TABLE parts (
    partnum     text,
    cost        float8
);

CREATE TEMP TABLE shipped (
    ttype       char(2),
    ordnum      int4,
    partnum     text,
    value       float8
);

CREATE TEMP VIEW shipped_view AS
    SELECT * FROM shipped WHERE ttype = 'wt';

CREATE RULE shipped_view_insert AS ON INSERT TO shipped_view DO INSTEAD
    INSERT INTO shipped VALUES('wt', new.ordnum, new.partnum, new.value);

INSERT INTO parts (partnum, cost) VALUES (1, 1234.56);

INSERT INTO shipped_view (ordnum, partnum, value)
    VALUES (0, 1, (SELECT cost FROM parts WHERE partnum = '1'));

SELECT * FROM shipped_view;

CREATE RULE shipped_view_update AS ON UPDATE TO shipped_view DO INSTEAD
    UPDATE shipped SET partnum = new.partnum, value = new.value
        WHERE ttype = new.ttype AND ordnum = new.ordnum;

UPDATE shipped_view SET value = 11
    FROM int4_tbl a JOIN int4_tbl b
      ON (a.f1 = (SELECT f1 FROM int4_tbl c WHERE c.f1 = b.f1))
    WHERE ordnum = a.f1;

SELECT * FROM shipped_view;