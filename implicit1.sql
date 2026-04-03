set serveroutput on
begin
UPDATE EMP SET BASICSALARY= BASICSALARY +
(BASICSALARY * 0.10) WHERE DEPTNO=3;
if SQL%NOTFOUND then
dbms_output.put_line('no active data set in
cursor.');
else
dbms_output.put_line('salary
updated..'||SQL%ROWCOUNT);
end if;
end;
/