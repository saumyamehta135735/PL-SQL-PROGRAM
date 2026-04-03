--employee backup insertion with user-defined exception

set serveroutput on
declare
	v_deptno   emp.deptno%TYPE:=&deptno;
	v_eid		emp.eid%TYPE;	
	v_ename	emp.ename%TYPE;
	v_salary	emp.salary%TYPE;

  cursor emp_cur is
  select eid, ename, salary from emp where deptno = v_deptno;

  no_dept_found exception;

begin
  if not emp_cur%isopen then
    open emp_cur;
  end if;

  if emp_cur%notfound then
    raise no_dept_found;
  end if;

for rec in emp_cur 
loop
    insert into emp_backup(emp_id, emp_name, salary, dept_no)
    values (rec.eid, rec.ename, rec.salary, rec.deptno);

dbms_output.put_line('inserted backup record for: ' || rec.ename);
  end loop;

  close emp_cur;

exception
  when no_dept_found then
    dbms_output.put_line('no employees found for department no: ' || v_deptno);
  when others then
    dbms_output.put_line('unexpected error: ' || sqlerrm);

end;
/

