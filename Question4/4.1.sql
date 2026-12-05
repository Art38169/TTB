SELECT DISTINCT c.Customer_ID, c.Name
FROM Customer c
JOIN Point_Balance pb ON pb.Customer_ID = c.Customer_ID
JOIN Promotions p     ON p.Merchant_Name = 'grab'
WHERE pb.Point_balance_date BETWEEN '2021-04-01' AND '2021-06-30'
  AND pb.Point_balance_date BETWEEN p.start_date AND p.end_date
  AND pb.Point_balance >= p.Req_point;