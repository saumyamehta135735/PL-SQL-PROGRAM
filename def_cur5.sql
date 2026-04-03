--Display first record of emp using explicit cursor use rowtype
set serveroutput on
declare
--declare cursor
cursor cur5 IS select * from emp;
--declare cursor variable
edata emp%ROWTYPE;
begin
open cur5;
loop
fetch cur5 INTO edata;
exit when cur5%notfound;
dbms_output.put_line('Employee Name:'||edata.ENAME);
dbms_output.put_line('Department Nomber:'||edata.DEPTNO);
dbms_output.put_line('Basic Salary:'||edata.BASICSALARY);
dbms_output.put_line('Gross Salary:'||edata.GROSSSALARY);
dbms_output.put_line('Age:'||edata.age);
dbms_output.put_line('-----------------------------------');
end loop;
close cur5;
end;
/