USE Bart;

DELETE FROM PartOrder;
DELETE FROM Part;
DELETE FROM EmployeeWO;
DELETE FROM Employee;
DELETE FROM WorkOrder;
DELETE FROM Car;
DELETE FROM Shop;
DELETE FROM Storeroom;
DELETE FROM Supplier;
	
INSERT INTO Storeroom(StoreroomID, ShopLocation, PartsStored, PartCapacity, LastWallCount) VALUES
(10,'Hayward',164,300,'2025-05-18'),
(11,'Richmond',283,400,'2025-02-23'),
(12,'Concord',375,400,'2025-07-29'),
(13,'Daly City',145,350,'2025-10-09'),
(14,NULL,128,200,'2025-12-05')
;
INSERT INTO Shop(ShopID,Location,Workstations,CraneNum,LiftNum,StorageCapacity,StoreroomID)
VALUES 
(1,'Hayward', 15, 6, 8, 450,10),
(2, 'Richmond', 10, 4, 6, 250,11),
(3, 'Concord', 8, 4, 4, 200,12),
(4, 'Daly City', 6, 2, 2, 150,13)
;
INSERT INTO Car(CarID,TotalServiceHrs,LastService,NextService,FirstService,ShopID) 
VALUES
(300,5920,'2021-02-04','2026-03-27','1999-05-13',1), 
(301,5469,'2021-08-12','2026-09-21','2000-02-22',2), 
(302,5368,'2022-07-24','2026-10-30','2000-05-29',3), 
(303,4962,'2022-06-13','2027-03-01','2002-01-07',4), 
(304,4835,'2023-03-27','2027-04-16','2003-04-17',1), 
(305,4726,'2023-10-22','2028-08-23','2004-01-14',2), 
(306,4593,'2023-04-19','2028-11-19','2005-07-26',3), 
(307,4524,'2024-12-16','2029-03-18','2007-02-12',1), 
(308,4479,'2025-01-11','2029-05-11','2007-10-19',2), 
(309,3419,'2025-02-18','2029-09-07','2008-12-24',1), 
(310,2054,'2025-05-15','2030-12-14','2010-03-14',2)
; 

INSERT INTO Employee(EmployeeID, FirstName, LastName, PayRate, HireDate, Address, ShopID)
VALUES 
(10000,'Jake','Lee',55.15,'2023-06-01','123 Heytea Way, Daly City,CA 94123',1),
(10001,'Antonia','Walsh',55.15,'2023-08-18','456 Circle Street, San Francisco, CA 94668',4),
(10002,'Wesley','Nguyen',43.21,'2023-10-11','789 Square Street, Oakland, CA 94578',2),
(10003,'John','Smith',45.45,'2023-10-12','321 Triangle Avenue, Vallejo, CA 96874',3),
(10004,'Jane','Doe',36.58,'2023-10-12', '654 Rectangle Street, Colma, CA 96874',2),
(10005,'Kendrick','Lamar',59.45,'2023-11-01','987 Star Road, Fremont CA 94513',4),
(10006,'Princess','Peach',51.34,'2023-12-01','12345 Rainbow Road, San Jose CA 96541',4),
(10007,'Rumi','Huntrix',55.65,'2024-01-01','32112 Seoul Street, San Francisco CA 96598',1),
(10008,'Zoey','Huntrix',55.65,'2024-01-01','32112 Seoul Street, San Francisco CA 96598',1),
(10009,'Mira','Huntrix',55.65,'2024-01-01','32112 Seoul Street, San Francisco CA 96598',1),
(10010,'Jinu','Saja',20.02,'2024-03-05','621 Demon Way, Oakland CA 97654',2),
(10011,'Gwi','Ma', 22.22,'2024-05-11','7213 King Street, Pacifica CA 94247',3)
;

INSERT INTO WorkOrder (WorkOrderID, Job, StartDate, EndDate, CarID) 
VALUES
(30, 'PM-A','2024-01-01','2024-01-05',300),
(31, 'PM-B','2024-01-02','2024-01-06',301),
(32, 'PM-C','2024-01-03','2024-01-07',302),
(33, 'RR HVAC','2024-01-04','2024-01-08',303),
(34, 'RR ASU','2024-01-05','2024-01-09',304),
(35, 'PM-A','2024-01-06','2024-01-10',305),
(36, 'PM-B','2024-01-07','2024-01-11',306),
(37, 'PM-C','2024-01-08','2024-01-12',307),
(38, 'RR HVAC','2024-01-09','2024-01-13',308),
(39, 'RR ASU','2024-01-10','2024-01-14',309),
(40, 'PM-A','2024-01-11','2024-01-15',310)
;


INSERT INTO Part(PartID, SerialNum, Cost, Quantity, LastAudit, LeadTime, WorkOrderID) 
VALUES 
(1000,'2N45J9D8Q4',2856.35,45,'2024-10-23',34,30), 
(1001,'3KFN5ODJGM',593.62,105,'2023-06-19',59,31), 
(1002,'79FJ4F96VK',278.95,263,'2022-10-24',18,32), 
(1003,'4KGNS05JFN',6842.06,198,'2024-02-06',26,33), 
(1004,'2NR58FGEWG',9184.28,296,'2025-09-04',49,34), 
(1005,'OUGB2493UG',1849.53,481,'2020-05-13',13,35), 
(1006,'H82F90240S',346.49,925,'2016-03-25',18,36), 
(1007,'7H3592R83N',81.49,865,'2021-07-20',16,37), 
(1008,'GHU2948BWD',482.95,105,'2022-01-29',28,38), 
(1009,'90SF3Q5MV4',368.91,128,'2020-11-17',22,39), 
(1010,'1F0PHUE4I9',9385.28,374,'2024-06-12',36,40)
;

INSERT INTO Supplier(SupplierID, Address, Salesperson, PhoneNum, ContractStart, ContractEnd) VALUES
(200,'1364 California Street, San Francisco CA 96547','Brian Turner' ,'415-204-5968', '2024-10-25', '2025-10-25'),
(201,'6767 Garden Avenue, Los Angeles CA 98136', 'King Kong', '689-415-7987', '2023-01-01', '2028-01-01'),
(202,'7676 Garden Avenue, Los Angeles CA 98136', 'Arthur Morgan', '689-312-8744', '2023-05-01', '2028-07-01'),
(203,'451 Alameda Way, Davis CA 98144', 'Bobby Brown', '479-664-9977', '2020-11-01', '2030-11-01'),
(204,'129 First Street, Austin TX 78441', 'Tiffany Tran', '713-541-7846', '2022-11-30', '2032-10-31'),
(205,'96 Second Street, Chicago IL 60637', 'Aiden Pearce', '456-555-8963', '2024-02-02', '2034-01-01')
;

INSERT INTO PartOrder(PartOrderID, OrderDate, DeliveryDate, SupplierID, StoreroomID, PartID) 
VALUES
(20,'2025-01-11', '2025-02-22', 200, 10, 1000),
(21,'2025-02-19', '2025-03-10', 201, 10, 1003),
(22,'2025-03-11', '2025-05-12', 202, 11, 1001),
(23,'2025-03-11', '2025-05-30', 202, 12, 1002),
(24,'2025-04-25', '2025-04-30', 203, 13, 1004),
(25,'2025-05-11', '2025-05-29', 204, 14, 1005),
(26,'2025-05-25', '2025-11-01', 205, 11, 1006),
(27,'2025-06-03', '2025-06-30', 200, 12, 1007),
(28,'2025-07-07', '2026-02-28', 201, 13, 1008),
(29,'2025-07-07', '2026-02-28', 201, 14, 1008),
(30,'2025-08-20', '2025-09-20', 202, 10, 1005),
(31,'2025-08-31', '2025-09-11', 203, 14, 1009),
(32,'2025-09-01', '2025-09-25', 204, 13, 1010),
(33,'2025-09-25', '2025-10-10', 205, 10, 1006)
;

INSERT INTO EmployeeWO(EmployeeID, WorkOrderID, HoursWorked) VALUES
(10000, 30, 12),
(10001, 31, 8),
(10002, 32, 16),
(10003, 33, 10),
(10004, 34, 14),
(10005, 35, 19),
(10006, 36, 7),
(10007, 37, 15),
(10008, 38, 6),
(10009, 39, 20),
(10010, 40, 11),
(10011, 40, 9)
;