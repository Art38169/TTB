SELECT t.Customer_ID,
       c.Name,
       t.Credit_Card_Number,
       COUNT(*)                          AS Num_Transactions,
       SUM(t.Transaction_Amount)         AS Total_Amount,
       AVG(t.Transaction_Amount)         AS Avg_Transaction_Amount
FROM CC_transactions t
JOIN Customer c ON c.Customer_ID = t.Customer_ID
WHERE t.Merchant_Name IN ('grab', 'food panda')
  AND t.Transaction_date BETWEEN '2021-04-01' AND '2021-06-30'
GROUP BY t.Customer_ID, c.Name, t.Credit_Card_Number
ORDER BY Avg_Transaction_Amount DESC;