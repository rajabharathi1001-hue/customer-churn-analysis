-- CREATE TABLE customer_data(
-- Customer_ID VARCHAR(50) PRIMARY KEY
-- Gender VARCHAR(20)
-- Age INT
-- Married VARCHAR(10)
-- State VARCHAR(50)
-- Number_of_Referrals INT
-- Tenure_in_Months INT
-- Value_Deal VARCHAR(50)
-- Phone_Service VARCHAR(10)
-- Multiple_Lines VARCHAR(10)
-- Internet_Service VARCHAR(10)
-- Internet_Type VARCHAR(50)
-- Online_Security VARCHAR(10)
-- Online_Backup VARCHAR(10)
-- Device_Protection_Plan VARCHAR(10)
-- Premium_Support VARCHAR(10)
-- Streaming_TV VARCHAR(10)
-- Streaming_Movies VARCHAR(10)
-- Streaming_Music VARCHAR(10)
-- Unlimited_Data VARCHAR(10)
-- Contract VARCHAR(50)
-- Paperless_Billing VARCHAR(10)
-- Payment_Method VARCHAR(50)
-- Monthly_Charge NUMERIC(10,2)
-- Total_Charges NUMERIC(10,2)
-- Total_Refunds NUMERIC(10,2)
-- Total_Extra_Data_Charges NUMERIC(10,2)
-- Total_Long_Distance_Charges NUMERIC(10,2)
-- Total_Revenue NUMERIC(10,2)
-- Customer_Status VARCHAR(20)
-- Churn_Category VARCHAR(50)
-- Churn_Reason TEXT
-- )



SELECT count( * )
FROM customer_data


SELECT *
FROM customer_data

-------------------
SELECT
Gender
COUNT(Gender) AS total_count
ROUND(
COUNT(Gender) * 100.0 /
(SELECT COUNT(*) FROM customer_data)
2
) AS percentage
FROM customer_data
GROUP BY Gender

SELECT  contract
count(contract) AS total_cont_count
round(
count(contract)*100.0/
(SELECT count(*) FROM customer_data)
2
) AS cont_percentage
FROM customer_data
GROUP BY contract

SELECT  state
count(state) AS total_state_count
round(
count(state)*100.0/
(SELECT count(*) FROM customer_data)
2
) AS state_perc
FROM customer_data
GROUP BY state
ORDER BY count(state) DESC

SELECT  customer_status
count(customer_status) AS total_status_count
round(
count(customer_status)*100.0/
(SELECT count(*) FROM customer_data)
2
) AS status_perc
FROM customer_data
GROUP BY customer_status
ORDER BY customer_status DESC

SELECT DISTINCT(internet_type)
FROM customer_data

-- SELECT
--     SUM(CASE WHEN Customer_ID IS NULL THEN 1 ELSE 0 END) AS Customer_ID_Null_Count
--
--     SUM(CASE WHEN Gender IS NULL THEN 1 ELSE 0 END) AS Gender_Null_Count
--
--     SUM(CASE WHEN Age IS NULL THEN 1 ELSE 0 END) AS Age_Null_Count
--
--     SUM(CASE WHEN Married IS NULL THEN 1 ELSE 0 END) AS Married_Null_Count
--
--     SUM(CASE WHEN State IS NULL THEN 1 ELSE 0 END) AS State_Null_Count
--
--     SUM(CASE WHEN Number_of_Referrals IS NULL THEN 1 ELSE 0 END) AS Number_of_Referrals_Null_Count
--
--     SUM(CASE WHEN Tenure_in_Months IS NULL THEN 1 ELSE 0 END) AS Tenure_in_Months_Null_Count
--
--     SUM(CASE WHEN Value_Deal IS NULL THEN 1 ELSE 0 END) AS Value_Deal_Null_Count
--
--     SUM(CASE WHEN Phone_Service IS NULL THEN 1 ELSE 0 END) AS Phone_Service_Null_Count
--
--     SUM(CASE WHEN Multiple_Lines IS NULL THEN 1 ELSE 0 END) AS Multiple_Lines_Null_Count
--
--     SUM(CASE WHEN Internet_Service IS NULL THEN 1 ELSE 0 END) AS Internet_Service_Null_Count
--
--     SUM(CASE WHEN Internet_Type IS NULL THEN 1 ELSE 0 END) AS Internet_Type_Null_Count
--
--     SUM(CASE WHEN Online_Security IS NULL THEN 1 ELSE 0 END) AS Online_Security_Null_Count
--
--     SUM(CASE WHEN Online_Backup IS NULL THEN 1 ELSE 0 END) AS Online_Backup_Null_Count
--
--     SUM(CASE WHEN Device_Protection_Plan IS NULL THEN 1 ELSE 0 END) AS Device_Protection_Plan_Null_Count
--
--     SUM(CASE WHEN Premium_Support IS NULL THEN 1 ELSE 0 END) AS Premium_Support_Null_Count
--
--     SUM(CASE WHEN Streaming_TV IS NULL THEN 1 ELSE 0 END) AS Streaming_TV_Null_Count
--
--     SUM(CASE WHEN Streaming_Movies IS NULL THEN 1 ELSE 0 END) AS Streaming_Movies_Null_Count
--
--     SUM(CASE WHEN Streaming_Music IS NULL THEN 1 ELSE 0 END) AS Streaming_Music_Null_Count
--
--     SUM(CASE WHEN Unlimited_Data IS NULL THEN 1 ELSE 0 END) AS Unlimited_Data_Null_Count
--
--     SUM(CASE WHEN Contract IS NULL THEN 1 ELSE 0 END) AS Contract_Null_Count
--
--     SUM(CASE WHEN Paperless_Billing IS NULL THEN 1 ELSE 0 END) AS Paperless_Billing_Null_Count
--
--     SUM(CASE WHEN Payment_Method IS NULL THEN 1 ELSE 0 END) AS Payment_Method_Null_Count
--
--     SUM(CASE WHEN Monthly_Charge IS NULL THEN 1 ELSE 0 END) AS Monthly_Charge_Null_Count
--
--     SUM(CASE WHEN Total_Charges IS NULL THEN 1 ELSE 0 END) AS Total_Charges_Null_Count
--
--     SUM(CASE WHEN Total_Refunds IS NULL THEN 1 ELSE 0 END) AS Total_Refunds_Null_Count
--
--     SUM(CASE WHEN Total_Extra_Data_Charges IS NULL THEN 1 ELSE 0 END) AS Total_Extra_Data_Charges_Null_Count
--
--     SUM(CASE WHEN Total_Long_Distance_Charges IS NULL THEN 1 ELSE 0 END) AS Total_Long_Distance_Charges_Null_Count
--
--     SUM(CASE WHEN Total_Revenue IS NULL THEN 1 ELSE 0 END) AS Total_Revenue_Null_Count
--
--     SUM(CASE WHEN Customer_Status IS NULL THEN 1 ELSE 0 END) AS Customer_Status_Null_Count
--
--     SUM(CASE WHEN Churn_Category IS NULL THEN 1 ELSE 0 END) AS Churn_Category_Null_Count
--
--     SUM(CASE WHEN Churn_Reason IS NULL THEN 1 ELSE 0 END) AS Churn_Reason_Null_Count
--
-- FROM customer_data


SELECT
COUNT(*) FILTER (WHERE Customer_ID IS NULL) AS Customer_ID_Null_Count,
COUNT(*) FILTER (WHERE Gender IS NULL) AS Gender_Null_Count,
COUNT(*) FILTER (WHERE Age IS NULL) AS Age_Null_Count,
COUNT(*) FILTER (WHERE Married IS NULL) AS Married_Null_Count,
COUNT(*) FILTER (WHERE State IS NULL) AS State_Null_Count,
COUNT(*) FILTER (WHERE Number_of_Referrals IS NULL) AS Number_of_Referrals_Null_Count,
COUNT(*) FILTER (WHERE Tenure_in_Months IS NULL) AS Tenure_in_Months_Null_Count,
COUNT(*) FILTER (WHERE Value_Deal IS NULL) AS Value_Deal_Null_Count,
COUNT(*) FILTER (WHERE Phone_Service IS NULL) AS Phone_Service_Null_Count,
COUNT(*) FILTER (WHERE Multiple_Lines IS NULL) AS Multiple_Lines_Null_Count,
COUNT(*) FILTER (WHERE Internet_Service IS NULL) AS Internet_Service_Null_Count,
COUNT(*) FILTER (WHERE Internet_Type IS NULL) AS Internet_Type_Null_Count,
COUNT(*) FILTER (WHERE Online_Security IS NULL) AS Online_Security_Null_Count,
COUNT(*) FILTER (WHERE Online_Backup IS NULL) AS Online_Backup_Null_Count,
COUNT(*) FILTER (WHERE Device_Protection_Plan IS NULL) AS Device_Protection_Plan_Null_Count,
COUNT(*) FILTER (WHERE Premium_Support IS NULL) AS Premium_Support_Null_Count,
COUNT(*) FILTER (WHERE Streaming_TV IS NULL) AS Streaming_TV_Null_Count,
COUNT(*) FILTER (WHERE Streaming_Movies IS NULL) AS Streaming_Movies_Null_Count,
COUNT(*) FILTER (WHERE Streaming_Music IS NULL) AS Streaming_Music_Null_Count,
COUNT(*) FILTER (WHERE Unlimited_Data IS NULL) AS Unlimited_Data_Null_Count,
COUNT(*) FILTER (WHERE Contract IS NULL) AS Contract_Null_Count,
COUNT(*) FILTER (WHERE Paperless_Billing IS NULL) AS Paperless_Billing_Null_Count,
COUNT(*) FILTER (WHERE Payment_Method IS NULL) AS Payment_Method_Null_Count,
COUNT(*) FILTER (WHERE Monthly_Charge IS NULL) AS Monthly_Charge_Null_Count,
COUNT(*) FILTER (WHERE Total_Charges IS NULL) AS Total_Charges_Null_Count,
COUNT(*) FILTER (WHERE Total_Refunds IS NULL) AS Total_Refunds_Null_Count,
COUNT(*) FILTER (WHERE Total_Extra_Data_Charges IS NULL) AS Total_Extra_Data_Charges_Null_Count,
COUNT(*) FILTER (WHERE Total_Long_Distance_Charges IS NULL) AS Total_Long_Distance_Charges_Null_Count,
COUNT(*) FILTER (WHERE Total_Revenue IS NULL) AS Total_Revenue_Null_Count,
COUNT(*) FILTER (WHERE Customer_Status IS NULL) AS Customer_Status_Null_Count,
COUNT(*) FILTER (WHERE Churn_Category IS NULL) AS Churn_Category_Null_Count,
COUNT(*) FILTER (WHERE Churn_Reason IS NULL) AS Churn_Reason_Null_Count
FROM customer_data;
--



CREATE TABLE prod_churn AS

SELECT
    Customer_ID,
    Gender,
    Age,
    Married,
    State,
    Number_of_Referrals,
    Tenure_in_Months,

    COALESCE(Value_Deal,'None') AS Value_Deal,

    Phone_Service,

    COALESCE(Multiple_Lines,'No') AS Multiple_Lines,

    Internet_Service,

    COALESCE(Internet_Type,'None') AS Internet_Type,

    COALESCE(Online_Security,'No') AS Online_Security,

    COALESCE(Online_Backup,'No') AS Online_Backup,

    COALESCE(Device_Protection_Plan,'No') AS Device_Protection_Plan,

    COALESCE(Premium_Support,'No') AS Premium_Support,

    COALESCE(Streaming_TV,'No') AS Streaming_TV,

    COALESCE(Streaming_Movies,'No') AS Streaming_Movies,

    COALESCE(Streaming_Music,'No') AS Streaming_Music,

    COALESCE(Unlimited_Data,'No') AS Unlimited_Data,

    Contract,
    Paperless_Billing,
    Payment_Method,
    Monthly_Charge,
    Total_Charges,
    Total_Refunds,
    Total_Extra_Data_Charges,
    Total_Long_Distance_Charges,
    Total_Revenue,
    Customer_Status,

    COALESCE(Churn_Category,'Others') AS Churn_Category,

    COALESCE(Churn_Reason,'Others') AS Churn_Reason

FROM customer_data;

SELECT *
FROM prod_churn;

SELECT
COUNT(*) FILTER (WHERE Customer_ID IS NULL) AS Customer_ID_Null_Count,
COUNT(*) FILTER (WHERE Gender IS NULL) AS Gender_Null_Count,
COUNT(*) FILTER (WHERE Age IS NULL) AS Age_Null_Count,
COUNT(*) FILTER (WHERE Married IS NULL) AS Married_Null_Count,
COUNT(*) FILTER (WHERE State IS NULL) AS State_Null_Count,
COUNT(*) FILTER (WHERE Number_of_Referrals IS NULL) AS Number_of_Referrals_Null_Count,
COUNT(*) FILTER (WHERE Tenure_in_Months IS NULL) AS Tenure_in_Months_Null_Count,
COUNT(*) FILTER (WHERE Value_Deal IS NULL) AS Value_Deal_Null_Count,
COUNT(*) FILTER (WHERE Phone_Service IS NULL) AS Phone_Service_Null_Count,
COUNT(*) FILTER (WHERE Multiple_Lines IS NULL) AS Multiple_Lines_Null_Count,
COUNT(*) FILTER (WHERE Internet_Service IS NULL) AS Internet_Service_Null_Count,
COUNT(*) FILTER (WHERE Internet_Type IS NULL) AS Internet_Type_Null_Count,
COUNT(*) FILTER (WHERE Online_Security IS NULL) AS Online_Security_Null_Count,
COUNT(*) FILTER (WHERE Online_Backup IS NULL) AS Online_Backup_Null_Count,
COUNT(*) FILTER (WHERE Device_Protection_Plan IS NULL) AS Device_Protection_Plan_Null_Count,
COUNT(*) FILTER (WHERE Premium_Support IS NULL) AS Premium_Support_Null_Count,
COUNT(*) FILTER (WHERE Streaming_TV IS NULL) AS Streaming_TV_Null_Count,
COUNT(*) FILTER (WHERE Streaming_Movies IS NULL) AS Streaming_Movies_Null_Count,
COUNT(*) FILTER (WHERE Streaming_Music IS NULL) AS Streaming_Music_Null_Count,
COUNT(*) FILTER (WHERE Unlimited_Data IS NULL) AS Unlimited_Data_Null_Count,
COUNT(*) FILTER (WHERE Contract IS NULL) AS Contract_Null_Count,
COUNT(*) FILTER (WHERE Paperless_Billing IS NULL) AS Paperless_Billing_Null_Count,
COUNT(*) FILTER (WHERE Payment_Method IS NULL) AS Payment_Method_Null_Count,
COUNT(*) FILTER (WHERE Monthly_Charge IS NULL) AS Monthly_Charge_Null_Count,
COUNT(*) FILTER (WHERE Total_Charges IS NULL) AS Total_Charges_Null_Count,
COUNT(*) FILTER (WHERE Total_Refunds IS NULL) AS Total_Refunds_Null_Count,
COUNT(*) FILTER (WHERE Total_Extra_Data_Charges IS NULL) AS Total_Extra_Data_Charges_Null_Count,
COUNT(*) FILTER (WHERE Total_Long_Distance_Charges IS NULL) AS Total_Long_Distance_Charges_Null_Count,
COUNT(*) FILTER (WHERE Total_Revenue IS NULL) AS Total_Revenue_Null_Count,
COUNT(*) FILTER (WHERE Customer_Status IS NULL) AS Customer_Status_Null_Count,
COUNT(*) FILTER (WHERE Churn_Category IS NULL) AS Churn_Category_Null_Count,
COUNT(*) FILTER (WHERE Churn_Reason IS NULL) AS Churn_Reason_Null_Count
FROM prod_churn;

SELECT * 
FROM prod_churn;

-- DROP VIEW IF EXISTS vwchurndata;

CREATE VIEW vwchurndata AS
SELECT *
FROM prod_churn
WHERE customer_status IN ('Churned','Stayed');

SELECT *
FROM vwchurndata;
    
SELECT * FROM vwchurndata;

CREATE VIEW vwjoindata AS SELECT *
  FROM prod_churn
 WHERE customer_status='Joined';

SELECT * FROM vwjoindata;

SELECT  DISTINCT(value_deal)
FROM prod_churn;

CREATE TABLE predicted_churned_customers (

    customer_id VARCHAR(50),
    gender VARCHAR(20),
    age INT,
    married VARCHAR(10),
    state VARCHAR(100),
    number_of_referrals INT,
    tenure_in_months INT,
    value_deal VARCHAR(100),
    phone_service VARCHAR(20),
    multiple_lines VARCHAR(20),
    internet_service VARCHAR(20),
    internet_type VARCHAR(50),
    online_security VARCHAR(20),
    online_backup VARCHAR(20),
    device_protection_plan VARCHAR(20),
    premium_support VARCHAR(20),
    streaming_tv VARCHAR(20),
    streaming_movies VARCHAR(20),
    streaming_music VARCHAR(20),
    unlimited_data VARCHAR(20),
    contract VARCHAR(50),
    paperless_billing VARCHAR(20),
    payment_method VARCHAR(50),

    monthly_charge DECIMAL(10,2),
    total_charges DECIMAL(10,2),
    total_refunds DECIMAL(10,2),
    total_extra_data_charges DECIMAL(10,2),
    total_long_distance_charges DECIMAL(10,2),
    total_revenue DECIMAL(10,2),

    customer_status VARCHAR(50),
    churn_category VARCHAR(100),
    churn_reason TEXT,

    customer_status_predicted INT
);