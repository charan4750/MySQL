--P03A
--c0943138
--Questions 1 to 3

--01

DECLAREN
    c_gold_min    CONSTANT NUMBER := 3500;
    c_silver_min  CONSTANT NUMBER := 2001;
    v_total_purchases NUMBER := :ENTER_TOTAL_PURCHASES;
BEGIN
    IF v_total_purchases > c_gold_min THEN
        DBMS_OUTPUT.PUT_LINE('The customer is a GOLD member');
    ELSIF v_total_purchases >= c_silver_min THEN
        DBMS_OUTPUT.PUT_LINE('The customer is a SILVER member');
    ELSE
        DBMS_OUTPUT.PUT_LINE('The customer is a BRONZE member');
    END IF;
END;

--02

DECLARE
    c_gold_min    CONSTANT NUMBER := 3500;
    c_silver_min  CONSTANT NUMBER := 2001;
    v_total_purchases NUMBER := :ENTER_TOTAL_PURCHASES;
    v_points          NUMBER;
BEGIN
    v_points := TRUNC(v_total_purchases / 50);
    DBMS_OUTPUT.PUT_LINE(v_points);
    CASE
        WHEN v_total_purchases > c_gold_min THEN
            DBMS_OUTPUT.PUT_LINE('The customer is a GOLD member');
        WHEN v_total_purchases >= c_silver_min THEN
            DBMS_OUTPUT.PUT_LINE('The customer is a SILVER member');
        ELSE
            DBMS_OUTPUT.PUT_LINE('The customer is a BRONZE member');
    END CASE;
END;

--03

DECLARE
    v_start_nn   NUMBER := :ENTER_START_NN;
    v_end_nn     NUMBER := :ENTER_END_NN;
    v_start_mmm  NUMBER := :ENTER_START_MMM;
    v_end_mmm    NUMBER := :ENTER_END_MMM;
BEGIN
    DBMS_OUTPUT.PUT_LINE('Available License Plates are:');
    FOR i IN v_start_nn .. v_end_nn LOOP
        FOR j IN v_start_mmm .. v_end_mmm LOOP
            DBMS_OUTPUT.PUT_LINE(i || '-' || j);
        END LOOP;
    END LOOP;
END;
