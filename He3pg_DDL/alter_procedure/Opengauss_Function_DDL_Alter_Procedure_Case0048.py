"""
Copyright (c) 2022 Huawei Technologies Co.,Ltd.

openGauss is licensed under Mulan PSL v2.
You can use this software according to the terms and conditions of the Mulan PSL v2.
You may obtain a copy of Mulan PSL v2 at:

          http://license.coscl.org.cn/MulanPSL2

THIS SOFTWARE IS PROVIDED ON AN "AS IS" BASIS, WITHOUT WARRANTIES OF ANY KIND,
EITHER EXPRESS OR IMPLIED, INCLUDING BUT NOT LIMITED TO NON-INFRINGEMENT,
MERCHANTABILITY OR FIT FOR A PARTICULAR PURPOSE.
See the Mulan PSL v2 for more details.
"""
"""
Case Type   : ALTER PROCEDURE
Case Name   : 使用参数default修改运行时参数enable_default_ustore_table,
              验证参数使用系统默认缺省设置off
Create At   : 2022/05/11
Owner       : opentestcase004
Description :
    1.创建存储过程
    2.使用参数default修改运行时参数enable_default_ustore_table
    3.新会话调用存储过程
    4.查询存储过程中建的表属性
    5.清理环境
Expect      :
    1.成功
    2.成功
    3.成功
    4.返回调用存储过程所建表属性不含USTORE
    5.成功
History     :
"""

import os
import unittest
from testcase.utils.Constant import Constant
from testcase.utils.CommonSH import CommonSH
from testcase.utils.Logger import Logger


class PROCEDURE(unittest.TestCase):
    def setUp(self):
        self.logger = Logger()
        self.logger.info(f'-----{os.path.basename(__file__)} start-----')
        self.primary_sh = CommonSH('PrimaryDbUser')
        self.Con = Constant()
        self.procedure = 'p_alter_procedure_0048'
        self.table = 't_alter_procedure_0048'

    def test_alter_procedure(self):
        step = 'step1:创建存储过程 expect:成功'
        self.logger.info(step)
        create_user = self.primary_sh.execut_db_sql(f'''
            create or replace procedure {self.procedure}()
            is
            begin
            drop table if exists {self.table};
            create table {self.table}(c_int int);
            end;
            ''')
        self.logger.info(create_user)
        self.assertIn(self.Con.CREATE_PROCEDURE_SUCCESS_MSG, create_user,
                      '执行失败' + step)

        step = 'step2:使用参数default修改运行时参数' \
               'enable_default_ustore_table expect:成功'
        self.logger.info(step)
        alter_procedure = self.primary_sh.execut_db_sql(
            f'''alter procedure p_alter_procedure_0048() set 
            enable_default_ustore_table to default;''')
        self.logger.info(alter_procedure)
        self.assertIn(self.Con.ALTER_FUNCTION_SUCCESS_MSG, alter_procedure,
                      '执行失败' + step)

        step = 'step3:新会话调用存储过程 expect:成功'
        self.logger.info(step)
        call_pro = self.primary_sh.execut_db_sql(
            f'''call {self.procedure}();''')
        self.logger.info(call_pro)
        self.assertNotIn('ERROR', call_pro, '执行失败' + step)
        self.assertIn(self.procedure, call_pro, '执行失败' + step)

        step = 'step4:查询存储过程中建的表属性 ' \
               'expect:返回调用存储过程所建表属性不含USTORE'
        self.logger.info(step)
        select_properties = self.primary_sh.execut_db_sql(
            f'''select reloptions from pg_class where relname='{self.table}';
            ''')
        self.logger.info(select_properties)
        self.assertNotIn('storage_type=USTORE', select_properties,
                         '执行失败' + step)

    def tearDown(self):
        step = 'step5:清理环境 expect:清理环境成功'
        self.logger.info(step)
        clean_environment = self.primary_sh.execut_db_sql(
            f'''drop table {self.table};
            drop procedure {self.procedure};''')
        self.logger.info(clean_environment)
        self.assertIn(self.Con.TABLE_DROP_SUCCESS, clean_environment,
                      '执行失败' + step)
        self.assertIn(self.Con.DROP_PROCEDURE_SUCCESS_MSG, clean_environment,
                      '执行失败' + step)
        self.logger.info(f'-----{os.path.basename(__file__)} end-----')
