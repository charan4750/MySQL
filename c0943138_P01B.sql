--P01B
--c0943138
--Questions 6 to 20 



--6

BEGIN
    DBMS_OUTPUT.PUT_LINE(TO_CHAR(SYSDATE, 'YYYY-MM-DD'));
    DBMS_OUTPUT.PUT_LINE(TO_CHAR(CURRENT_DATE, 'YYYY-MM-DD'));
END; 


--7

DECLARE v_counter NUMBER;
BEGIN
    v_counter := v_counter + 1;
    DBMS_OUTPUT.PUT_LINE('Counter is ' || v_counter);
END;


--8

DECLARE v_counter NUMBER := 300;
BEGIN
    v_counter := v_counter + 1;
    DBMS_OUTPUT.PUT_LINE('Counter is ' || v_counter);
END;


--9

DECLARE v_counter NUMBER NOT NULL := 0;
BEGIN
    v_counter := v_counter + 1;
    DBMS_OUTPUT.PUT_LINE('Counter is ' || v_counter);
END;


--10

DECLARE v_counter NUMBER NOT NULL := 500;
BEGIN
    v_counter := v_counter + 1;
    DBMS_OUTPUT.PUT_LINE('Counter is ' || v_counter);
END;


--11

DECLARE v_default_date DATE DEFAULT SYSDATE;
BEGIN DBMS_OUTPUT.PUT_LINE('The default date is ' || TO_CHAR(v_default_date, 'YYYY-MM-DD'));
END;


--12

DECLARE TAX_RATE CONSTANT NUMBER := 0.13;
BEGIN DBMS_OUTPUT.PUT_LINE('The tax rate is ' || (TAX_RATE * 100) || ' percent');
END;


--13

DECLARE CONSTANT1 CONSTANT VARCHAR2(20) := 'ABC';
BEGIN DBMS_OUTPUT.PUT_LINE('The value is ' || CONSTANT1);
END;


--14

DECLARE v_myname VARCHAR2(20) := 'Charan';
BEGIN
    v_myname := 'charan';
    DBMS_OUTPUT.PUT_LINE('My name is ' || v_myname);
END;


--15

DECLARE
    c_tax_rate CONSTANT NUMBER := 0.075;
    v_amount   NUMBER := 850.55;
    v_tax      NUMBER;
BEGIN
    v_tax := v_amount * c_tax_rate;
    DBMS_OUTPUT.PUT_LINE('Amount: ' || v_amount);
    DBMS_OUTPUT.PUT_LINE('Tax (7.5%): ' || ROUND(v_tax, 2));
END;


--16

DECLARE v_salary NUMBER;
BEGIN v_salary := 'abc';
EXCEPTION WHEN OTHERS THEN DBMS_OUTPUT.PUT_LINE('An error occurred. Error Code: ' || SQLCODE );
        DBMS_OUTPUT.PUT_LINE('Error Message: ' || SQLERRM);
END;


--17

DECLARE
    v_monthly_salary NUMBER := 4250.44;
    v_annual_salary  NUMBER;
BEGIN
    v_annual_salary := v_monthly_salary * 12;
    DBMS_OUTPUT.PUT_LINE('Annual Salary: ' || TO_CHAR(v_annual_salary, '$99,999.99'));
END;


--18

BEGIN DBMS_OUTPUT.PUT_LINE('My age is ' || :age || ' years.');
END;


--19

DECLARE
    c_tax_rate CONSTANT NUMBER := 0.075;
    v_tax      NUMBER;
    v_total    NUMBER;
BEGIN
    v_tax := :ENTER_PRICE * c_tax_rate;
    v_total := :ENTER_PRICE + v_tax;
    DBMS_OUTPUT.PUT_LINE('Item code: ' || UPPER(:Enter_item_CODE));
    DBMS_OUTPUT.PUT_LINE('Item name: ' || INITCAP(:Enter_item_NAME));
    DBMS_OUTPUT.PUT_LINE('Price: ' || TO_CHAR(:ENTER_PRICE, '$9,999.99'));  
    DBMS_OUTPUT.PUT_LINE('Tax: ' || TO_CHAR(v_tax, '$9,999.99'));            
    DBMS_OUTPUT.PUT_LINE('Total amount: ' || TO_CHAR(v_total, '$9,999.99'));  
EXCEPTION WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('Error Code: ' || SQLCODE);
        DBMS_OUTPUT.PUT_LINE('Error Message: ' || SQLERRM);
END;

--20

DECLARE v_total_inventory NUMBER;
BEGIN
    v_total_inventory := :ENTER_UNIT_PRICE * :ENTER_INVENTORY;
    DBMS_OUTPUT.PUT_LINE('Product code: ' || UPPER(:ENTER_PRODUCT_CODE));
    DBMS_OUTPUT.PUT_LINE('Product name: ' || UPPER(:ENTER_PRODUCT_NAME));
    DBMS_OUTPUT.PUT_LINE('Unit price: ' || TO_CHAR(:ENTER_UNIT_PRICE, '$9,999.99'));
    DBMS_OUTPUT.PUT_LINE('Inventory: ' || :ENTER_INVENTORY);
    DBMS_OUTPUT.PUT_LINE('Total dollar inventory: ' || TO_CHAR(v_total_inventory, '$9,999.99'));
EXCEPTION WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('Error Code: ' || SQLCODE);
        DBMS_OUTPUT.PUT_LINE('Error Message: ' || SQLERRM);
END;
