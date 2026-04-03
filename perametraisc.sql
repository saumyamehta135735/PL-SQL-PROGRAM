--display ename,deptno and basicsalary who are working in
department no 10 . use parametrised cursor with cursor for loop
set serveroutput on
declare
cursor cur1 (dno number) IS select ename, deptno,basicsalary
from emp where deptno=dno;
begin
for r1 IN cur1(3)
loop
dbms_output.put_line('Ename: '||r1.ename ||' Deptno: '||
r1.deptno||' Salary :' ||r1.basicsalary);
end loop;
end;
/