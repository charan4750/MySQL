--P01A
--c0943138
--Questions 1 to 5


--1

BEGIN
    DBMS_OUTPUT.PUT_LINE('Last day of the month: ' || TO_CHAR(LAST_DAY(SYSDATE), 'YYYY-MM-DD'));
END;


--2

DECLARE v_salary NUMBER := 7500.00;
BEGIN DBMS_OUTPUT.PUT_LINE('Salary: ' || TO_CHAR(v_salary, '$9,999.99'));
END;


--3

DECLARE v_book_type VARCHAR2(20) := 'fiction';
BEGIN DBMS_OUTPUT.PUT_LINE('The book type is ' || v_book_type);
END;


--4

DECLARE v_text VARCHAR2(15);
BEGIN
    v_text := 'PL/SQL is easy';
    DBMS_OUTPUT.PUT_LINE(v_text);
END;


--5

DECLARE v_gross_pay NUMBER := 6000.00; c_tax_rate  CONSTANT NUMBER := 0.18; v_tax NUMBER;  v_net_pay NUMBER;
BEGIN
    v_tax := v_gross_pay * c_tax_rate;
    v_net_pay := v_gross_pay - v_tax;
    DBMS_OUTPUT.PUT_LINE(LPAD('Gross Pay: ', 15) || TO_CHAR(v_gross_pay, '$9,999.99'));
    DBMS_OUTPUT.PUT_LINE(LPAD('Tax (18%): ', 15) || TO_CHAR(v_tax, '$9,999.99'));
    DBMS_OUTPUT.PUT_LINE(LPAD('Net Pay: ', 15) || TO_CHAR(v_net_pay, '$9,999.99'));
END;




