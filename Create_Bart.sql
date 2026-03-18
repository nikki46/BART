CREATE DATABASE Bart;﻿
USE Bart;

DROP TABLE IF EXISTS PartOrder;
DROP TABLE IF EXISTS Part;
DROP TABLE IF EXISTS EmployeeWO;
DROP TABLE IF EXISTS Employee;
DROP TABLE IF EXISTS WorkOrder;
DROP TABLE IF EXISTS Car;
DROP TABLE IF EXISTS Shop;
DROP TABLE IF EXISTS Storeroom;
DROP TABLE IF EXISTS Supplier;

CREATE TABLE Storeroom(
	StoreroomID INT NOT NULL,
	ShopLocation VARCHAR(45),
	PartsStored INT,
	PartCapacity INT,
	LastWallCount DATE,
	-- constraints
	CONSTRAINT Storeroom_pk PRIMARY KEY (StoreroomID)
);

CREATE TABLE Shop(
	ShopID INT NOT NULL,
	Location VARCHAR(50),
	Workstations INT,
	CraneNum INT,
	LiftNum INT,
	StorageCapacity INT,
	-- fks
	StoreroomID INT NOT NULL,
	-- pk constraint
	CONSTRAINT Shop_pk PRIMARY KEY (ShopID),
	CONSTRAINT Storeroom_fk1 FOREIGN KEY (StoreroomID) REFERENCES Storeroom(StoreroomID)
);

CREATE TABLE Car(
	CarID INT NOT NULL,
	TotalServiceHrs INT,
	LastService DATE,
	NextService DATE,
	FirstService DATE,
	-- fks
	ShopID INT NOT NULL,
	-- constraints
	CONSTRAINT Car_pk PRIMARY KEY (CarID),
	CONSTRAINT Shop_fk1 FOREIGN KEY (ShopID) REFERENCES Shop(ShopID)
);

CREATE TABLE Employee(
	EmployeeID INT NOT NULL,
	FirstName VARCHAR(50),
	LastName VARCHAR(50),
	PayRate DECIMAL(10,2),
	HireDate DATE,
	Address VARCHAR(50),
	-- fks
	ShopID INT NOT NULL,
	-- constraints
	CONSTRAINT Employee_pk PRIMARY KEY (EmployeeID),
	CONSTRAINT Shop_fk2 FOREIGN KEY (ShopID) REFERENCES Shop(ShopID)
);

CREATE TABLE WorkOrder(
	WorkOrderID INT NOT NULL,
	Job VARCHAR(30),
	StartDate DATE,
	EndDate DATE,
	-- fks
	CarID INT NOT NULL,
	-- pk and fk constraints
	CONSTRAINT WorkOrder_pk PRIMARY KEY (WorkOrderID),
	CONSTRAINT Car_fk FOREIGN KEY (CarID) REFERENCES Car(CarID)
);

CREATE TABLE Part(
	PartID INT NOT NULL,
	SerialNum VARCHAR(10),
	Cost DECIMAL(10,2),
	Quantity INT,
	LastAudit DATE,
	LeadTime INT,
	-- fk
	WorkOrderID INT NOT NULL,
	-- constraints
	CONSTRAINT Part_pk PRIMARY KEY (PartID),
	CONSTRAINT WorkOrder_fk1 FOREIGN KEY (WorkOrderID) REFERENCES WorkOrder(WorkOrderID)
);

CREATE TABLE Supplier(
	SupplierID INT NOT NULL,
	Address VARCHAR(50),
	Salesperson VARCHAR(30),
	PhoneNum VARCHAR(12),
	ContractStart DATE,
    ContractEnd DATE,
	-- pk constraints
	CONSTRAINT Supplier_pk PRIMARY KEY (SupplierID)
);

CREATE TABLE PartOrder(
	PartOrderID INT NOT NULL,
	OrderDate DATE,
	DeliveryDate DATE,
	-- fks
	SupplierID INT NOT NULL,
	StoreroomID INT NOT NULL,
	PartID INT NOT NULL,
	-- pk and fk constraints
	CONSTRAINT PartOrder_pk PRIMARY KEY (PartOrderID),
	CONSTRAINT Supplier_fk FOREIGN KEY (SupplierID) REFERENCES Supplier(SupplierID),
	CONSTRAINT Storeroom_fk2 FOREIGN KEY (StoreroomID) REFERENCES Storeroom(StoreroomID),
	CONSTRAINT Part_fk FOREIGN KEY (PartID) REFERENCES Part(PartID)
);

CREATE TABLE EmployeeWO(
	EmployeeID INT NOT NULL,
	WorkOrderID INT NOT NULL,
	HoursWorked INT NOT NULL,
	-- pk and fk constraints
	CONSTRAINT EmployeeWO_pk PRIMARY KEY (EmployeeID, WorkOrderID),
	CONSTRAINT Employee_fk FOREIGN KEY (EmployeeID) REFERENCES Employee(EmployeeID),
	CONSTRAINT WorkOrder_fk2 FOREIGN KEY (WorkOrderID) REFERENCES WorkOrder(WorkOrderID)
);
