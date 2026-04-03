--print ename,salary and deptno who are working in deptno 10 with
explicit cursor use parameterized cursor
set serveroutput on
declare
cursor cur2(d number) IS select * from emp where deptno=d;
data cur2%ROWTYPE;
begin
open cur2(20);
loop
fetch cur2 INTO data;
EXIT WHEN NOT cur2%FOUND;
dbms_output.put_line('Ename: '||data.ename||' Deptno:'||
data.deptno||' Salary:'||data.basicsalary);
end loop;
close cur2;

end;
/