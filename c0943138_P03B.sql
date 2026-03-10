--c0943138
--P03B
--Questions 4 - 6

--04

DECLARE
    v_membership   CHAR(1) := UPPER(:ENTER_MEMBERSHIP_STATUS);
    v_quantity     NUMBER  := :ENTER_QUANTITY_ORDERED;
    v_shipping     NUMBER;
BEGIN
    CASE
        WHEN v_membership = 'Y' THEN
            CASE
                WHEN v_quantity BETWEEN 0 AND 3  THEN v_shipping := 3;
                WHEN v_quantity BETWEEN 4 AND 6  THEN v_shipping := 5;
                WHEN v_quantity BETWEEN 7 AND 10 THEN v_shipping := 7;
                ELSE v_shipping := 9;
            END CASE;
        ELSE
            CASE
                WHEN v_quantity BETWEEN 0 AND 3  THEN v_shipping := 5;
                WHEN v_quantity BETWEEN 4 AND 6  THEN v_shipping := 7.5;
                WHEN v_quantity BETWEEN 7 AND 10 THEN v_shipping := 10;
                ELSE v_shipping := 12;
            END CASE;
    END CASE;
    DBMS_OUTPUT.PUT_LINE('Membership status: ' || v_membership);
    DBMS_OUTPUT.PUT_LINE('Quantity ordered: ' || v_quantity);
    DBMS_OUTPUT.PUT_LINE('Shipping cost = $' || TO_CHAR(v_shipping, '99.00'));
END;


--05

DECLARE
    v_loan_amount   NUMBER := :ENTER_LOAN_AMOUNT;
    v_payment       NUMBER := :ENTER_LOAN_PAYMENT;
    v_balance       NUMBER;
    v_payments      NUMBER;
BEGIN
    v_payments := FLOOR(v_loan_amount / v_payment);
    v_balance  := v_loan_amount;
    DBMS_OUTPUT.PUT_LINE('Loan Amount: $' || TO_CHAR(v_loan_amount, '9,999.00'));
    DBMS_OUTPUT.PUT_LINE('Loan Payment: $' || TO_CHAR(v_payment, '9,999.00'));
    DBMS_OUTPUT.PUT_LINE('Equal Payments: ' || v_payments);
    DBMS_OUTPUT.PUT_LINE('Payment#    Balance');
    DBMS_OUTPUT.PUT_LINE('--------    -------');
    FOR i IN 1 .. v_payments LOOP
        v_balance := v_balance - v_payment;
        DBMS_OUTPUT.PUT_LINE(
            RPAD(i, 12) || TO_CHAR(v_balance, '9,999.00')
        );
    END LOOP;
    DBMS_OUTPUT.PUT_LINE('Outstanding balance: $' || TO_CHAR(v_balance, '9,999.00'));
END;


--06

DECLARE
    c_I_100_249  CONSTANT NUMBER := 30;
    c_I_250_499  CONSTANT NUMBER := 20;
    c_I_ge500    CONSTANT NUMBER := 20;
    c_B_lt100    CONSTANT NUMBER := 20;
    c_B_100_499  CONSTANT NUMBER := 10;
    c_B_500_999  CONSTANT NUMBER := 5;
    c_B_ge1000   CONSTANT NUMBER := 0;
    c_G_lt100    CONSTANT NUMBER := 5;
    c_G_ge100    CONSTANT NUMBER := 0;
    v_donor_name    gl_donors.donor_name%TYPE;
    v_donor_type    gl_donors.donor_type%TYPE;
    v_monthly_amt   gl_donors.monthly_pledge_amount%TYPE;
    v_pledge_months gl_donors.pledge_months%TYPE;
    v_total_pledge NUMBER;
    v_match_amount NUMBER;

BEGIN
    SELECT donor_name,
           donor_type,
           monthly_pledge_amount,
           pledge_months
    INTO   v_donor_name,
           v_donor_type,
           v_monthly_amt,
           v_pledge_months
    FROM   gl_donors
    WHERE  donor_id = :ENTER_DONOR_ID;
    v_total_pledge := NVL(v_monthly_amt,0) * NVL(v_pledge_months,0);
    IF v_donor_type = 'I' THEN
        IF v_total_pledge < 100 THEN
            v_match_amount := 0;
        ELSIF v_total_pledge BETWEEN 100 AND 249 THEN
            v_match_amount := CEIL(v_total_pledge * c_I_100_249 / 100);
        ELSIF v_total_pledge BETWEEN 250 AND 499 THEN
            v_match_amount := CEIL(v_total_pledge * c_I_250_499 / 100);
        ELSE
            v_match_amount := CEIL(v_total_pledge * c_I_ge500 / 100);
        END IF;
    ELSIF v_donor_type = 'B' THEN
        IF v_total_pledge < 100 THEN
            v_match_amount := CEIL(v_total_pledge * c_B_lt100 / 100);
        ELSIF v_total_pledge BETWEEN 100 AND 499 THEN
            v_match_amount := CEIL(v_total_pledge * c_B_100_499 / 100);
        ELSIF v_total_pledge BETWEEN 500 AND 999 THEN
            v_match_amount := CEIL(v_total_pledge * c_B_500_999 / 100);
        ELSE
            v_match_amount := CEIL(v_total_pledge * c_B_ge1000 / 100);
        END IF;
    ELSIF v_donor_type = 'G' THEN
        IF v_total_pledge < 100 THEN
            v_match_amount := CEIL(v_total_pledge * c_G_lt100 / 100);
        ELSE
            v_match_amount := CEIL(v_total_pledge * c_G_ge100 / 100);
        END IF;
    ELSE
        v_match_amount := 0;
    END IF;
    DBMS_OUTPUT.PUT_LINE('Donor pledge for ' || v_donor_name);
    DBMS_OUTPUT.PUT_LINE(
        'Donor type: ' ||
        CASE v_donor_type
            WHEN 'I' THEN 'Individual'
            WHEN 'B' THEN 'Business'
            WHEN 'G' THEN 'Grant Funds'
        END
    );
    DBMS_OUTPUT.PUT_LINE('Amount pledged: $' || v_total_pledge || '.00');
    DBMS_OUTPUT.PUT_LINE('Match amount: $' || v_match_amount || '.00');

EXCEPTION WHEN NO_DATA_FOUND THEN DBMS_OUTPUT.PUT_LINE('Donor ID not found.');
END;

