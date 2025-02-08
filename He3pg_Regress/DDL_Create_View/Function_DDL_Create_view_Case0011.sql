-- @testpoint: Regress, Function, DDL_Create_view
-- @owner: wuxiaofeng 
CREATE VIEW unspecified_types AS
  SELECT 42 as i, 42.5 as num, 'foo' as u, 'foo'::unknown as u2, null as n;
\d+ unspecified_types
SELECT * FROM unspecified_types;