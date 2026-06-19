--  @owner: Lidiankun
--数据定义 f char(5)，预期value too long for type character(5)
INSERT INTO arrtest (f)
VALUES ('{"too long"}');