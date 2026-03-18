USE Bart;

-- For all employees living in SF, show employee names and shops they work in
SELECT Employee.FirstName, Employee.LastName, Shop.Location FROM Employee
INNER JOIN Shop ON Employee.ShopID = Shop.ShopID
WHERE Employee.Address LIKE '%San Francisco%'
ORDER BY Employee.LastName ASC
;

-- show all parts that cost more than or equal to 300
SELECT PartID, SerialNum, Cost, Quantity FROM Part
WHERE Cost >= 300.00
;

-- show how many times a part has been ordered
SELECT Part.PartID, Part.SerialNum, Count(PartOrderID) AS 'Times Ordered' FROM Part
INNER JOIN PartOrder ON Part.PartID = PartOrder.PartID
GROUP BY Part.PartID, Part.SerialNum
;

-- how many hours has an employee worked on a car for each car
SELECT Car.CarID, SUM(EmployeeWO.HoursWorked) AS TotalLaborHours
FROM EmployeeWO 
INNER JOIN Workorder ON EmployeeWO.WorkOrderID=WorkOrder.WorkorderID
INNER JOIN Car ON WorkOrder.CarID=Car.CarID
GROUP BY Car.CarID
ORDER BY SUM(EmployeeWO.HoursWorked) DESC
;

-- show supplier information if contract started between January 1, 2022 and January 1, 2025
SELECT Supplier.SupplierID, Supplier.PhoneNum FROM Supplier 
WHERE Supplier.ContractStart >= '2022-01-01' AND Supplier.ContractStart <= '2025-01-01'
ORDER BY Supplier.SupplierID
;
-- display all storerooms that have a valid shop location and whose storage capacity exceeds 250 parts.
SELECT Storeroom.ShopLocation, SUM(Storeroom.PartCapacity) AS TotalCapacity, COUNT(Storeroom.StoreroomID) AS NumStorerooms
FROM Storeroom
WHERE Storeroom.ShopLocation IS NOT NULL
GROUP BY Storeroom.ShopLocation
HAVING SUM(Storeroom.PartCapacity) > 250
ORDER BY TotalCapacity DESC
;
