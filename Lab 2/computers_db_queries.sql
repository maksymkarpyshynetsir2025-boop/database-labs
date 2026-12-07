USE computers_db;


SELECT model, speed, hd, price
FROM Laptop
WHERE screen >= 12
ORDER BY price DESC;



SELECT *
FROM Outcome
WHERE MONTH(date) = 3;



SELECT DISTINCT p.model, p.maker
FROM Product p
JOIN PC pc ON p.model = pc.model
WHERE pc.price < 600;



SELECT DISTINCT maker
FROM Product
WHERE type = 'PC' 
  AND maker IN (SELECT maker FROM Product WHERE type = 'Laptop');



SELECT DISTINCT maker
FROM Product
WHERE type = 'Laptop'
  AND maker NOT IN (SELECT maker FROM Product WHERE type = 'Printer');



SELECT CONCAT('середня ціна = ', AVG(price)) AS avg_laptop_price
FROM Laptop;



SELECT p.maker, pr.price
FROM Product p
JOIN Printer pr ON p.model = pr.model
WHERE pr.color = 'n'
  AND pr.price = (SELECT MIN(price) FROM Printer WHERE color = 'n');


SELECT DISTINCT maker,
       (SELECT COUNT(*) FROM Product p2 WHERE p2.maker = p1.maker AND p2.type = 'PC') AS pc,
       (SELECT COUNT(*) FROM Product p2 WHERE p2.maker = p1.maker AND p2.type = 'Laptop') AS laptop,
       (SELECT COUNT(*) FROM Product p2 WHERE p2.maker = p1.maker AND p2.type = 'Printer') AS printer
FROM Product p1;



SELECT point, date, SUM(inc) AS inc, SUM(`out`) AS `out`
FROM (
    SELECT point, date, SUM(inc) AS inc, 0 AS `out` FROM Income GROUP BY point, date
    UNION
    SELECT point, date, 0 AS inc, SUM(`out`) AS `out` FROM Outcome GROUP BY point, date
) AS combined
GROUP BY point, date;



SELECT p.maker, p.model, p.type, pc.price FROM Product p JOIN PC pc ON p.model = pc.model WHERE p.maker = 'B'
UNION
SELECT p.maker, p.model, p.type, l.price FROM Product p JOIN Laptop l ON p.model = l.model WHERE p.maker = 'B'
UNION
SELECT p.maker, p.model, p.type, pr.price FROM Product p JOIN Printer pr ON p.model = pr.model WHERE p.maker = 'B';