/* Delete repeated database */
--DROP DATABASE BBH_Huy_Nguyen

/* Create the database */
CREATE DATABASE BBH_Huy_Nguyen
GO

/* Create the tables */
USE BBH_Huy_Nguyen

CREATE TABLE Customers
(
  CustomerID VARCHAR(10) NOT NULL PRIMARY KEY,
  CustFirstName VARCHAR(20) NOT NULL,
  CustLastName VARCHAR(20) NOT NULL,
  CustAddress VARCHAR(40) NULL,
  CustCity VARCHAR(20) NULL,
  CustState VARCHAR(2) NULL,
  CustZip VARCHAR(10) NULL,
  CustPhone VARCHAR(12) NOT NULL,
  CustEmail VARCHAR(40) NOT NULL,

  CHECK (CustState LIKE '[A-Z][A-Z]')
)

CREATE TABLE Orders
(
  OrderID VARCHAR(10) NOT NULL PRIMARY KEY,
  CustomerID VARCHAR(10) NOT NULL REFERENCES Customers(CustomerID),
  OrderDate SMALLDATETIME NOT NULL,
  RequiredDate SMALLDATETIME NULL
)

CREATE TABLE Inventory
(
  PartNumber VARCHAR(10) NOT NULL PRIMARY KEY,
  PartDescription VARCHAR(50) NULL,
  EOQ DECIMAL(4,0) NULL,
  StockPrice DECIMAL(9,2) NULL,
  ReorderLevel DECIMAL(5,0) NULL,
  StockLevel DECIMAL(5,0) NULL,
  StockOnOrder DECIMAL(5,0) NULL DEFAULT 0,
  Weight DECIMAL(9,3) NULL
)

CREATE TABLE OrderLine
(
  OrderID VARCHAR(10) NOT NULL REFERENCES Orders(OrderID),
  PartNumber VARCHAR(10) NOT NULL REFERENCES Inventory(PartNumber),
  UnitPrice DECIMAL(9,2) NULL,
  OrderQuantity DECIMAL(9,0) NULL,
  Discount DECIMAL(6,2) DEFAULT 0,
  Status VARCHAR(15) NOT NULL,

  PRIMARY KEY (OrderID, PartNumber)
)

CREATE TABLE Employees
(
  EmployeeID VARCHAR(10) NOT NULL PRIMARY KEY,
  FirstName VARCHAR(20) NOT NULL,
  LastName VARCHAR(20) NOT NULL,
  Address VARCHAR(40) NULL,
  City VARCHAR(20) NULL,
  State VARCHAR(2) NULL,
  Zip VARCHAR(10) NULL,
  Phone VARCHAR(12) NOT NULL,
  Email VARCHAR(40) NOT NULL,
  HireDate SMALLDATETIME NULL,
  ReleaseDate SMALLDATETIME NULL,
  Type VARCHAR(10) NULL,
  TempService VARCHAR(10) NULL,
  Department VARCHAR(50) NULL,
  SalaryWage DECIMAL(9,2) NULL,

  CHECK (State LIKE '[A-Z][A-Z]')
)

CREATE TABLE Shippers
(
  ShipperID DECIMAL(4,0) NOT NULL PRIMARY KEY,
  ShipperName VARCHAR(25) NULL,
  ContactName VARCHAR(20) NULL,
  ShipperPhone VARCHAR(12) NOT NULL,
  ShipperEmail VARCHAR(40) NOT NULL,
  ShipperFax VARCHAR(12) NULL,
  MaxPackageWeight DECIMAL(9,2) NULL,
  FreightPerLb DECIMAL(9,2) NULL
)

CREATE TABLE Shipment
(
  ShipmentID VARCHAR(10) NOT NULL PRIMARY KEY,
  OrderID VARCHAR(10) NULL REFERENCES Orders(OrderID),
  ShipperID DECIMAL(4,0) NULL REFERENCES Shippers(ShipperID),
  ShipName VARCHAR(20) NULL,
  ShipAddress VARCHAR(40) NULL,
  ShipCity VARCHAR(20) NULL,
  ShipState VARCHAR(2) NULL,
  ShipZip VARCHAR(10) NULL,

  CHECK (ShipState LIKE '[A-Z][A-Z]')
)

CREATE TABLE Packaging
(
  ShipmentID VARCHAR(10) NOT NULL REFERENCES Shipment(ShipmentID),
  PackageNumber DECIMAL(10,0) NOT NULL,
  EmployeeID VARCHAR(10) NULL REFERENCES Employees(EmployeeID),
  ShippedDate SMALLDATETIME NULL,

  PRIMARY KEY (ShipmentID, PackageNumber)
)

GO

/* Insert the data */
USE BBH_Huy_Nguyen

INSERT INTO Employees
VALUES 
  -- 15 actives
  ('A01', 'David', 'Jackson', NULL, NULL, NULL, NULL, '800-000-0001', 'active01@employee.com', '2020-01-03', NULL, 'Permanent', NULL, 'Customer Service', NULL),
  ('A02', 'Branden', 'Williams', NULL, NULL, NULL, NULL, '800-000-0002', 'active02@employee.com', '2020-02-01', NULL, 'Permanent', NULL, 'Human Resources', NULL),
  ('A03', 'Christine', 'Browm', NULL, NULL, NULL, NULL, '800-000-0003', 'active03@employee.com', '2020-02-21', NULL, 'Temporary', 'Internship', 'Customer Service', NULL),
  ('A04', 'David', 'Wilson', NULL, NULL, NULL, NULL, '800-000-0004', 'active04@employee.com', '2020-03-13', NULL, 'Permanent', NULL, 'Customer Service', NULL),
  ('A05', 'Emilie', 'Garcia', NULL, NULL, NULL, NULL, '800-000-0005', 'active05@employee.com', '2020-04-05', NULL, 'Permanent', NULL, 'Operations', NULL),
  ('A06', 'Frank', 'Miller', NULL, NULL, NULL, NULL, '800-000-0006', 'active06@employee.com', '2020-04-30', NULL, 'Permanent', NULL, 'Operations', NULL),
  ('A07', 'Glenn', 'Rodriguez', NULL, NULL, NULL, NULL, '800-000-0007', 'active07@employee.com', '2020-06-04', NULL, 'Permanent', NULL, 'Operations', NULL),
  ('A08', 'Harry', 'Martinez', NULL, NULL, NULL, NULL, '800-000-0008', 'active08@employee.com', '2020-07-12', NULL, 'Permanent', NULL, 'Operations', NULL),
  ('A09', 'Iris', 'Hernandez', NULL, NULL, NULL, NULL, '800-000-0009', 'active09@employee.com', '2020-07-23', NULL, 'Temporary', 'Internship', 'Operations', NULL),
  ('A10', 'Jack', 'Lopez', NULL, NULL, NULL, NULL, '800-000-0010', 'active10@employee.com', '2020-09-16', NULL, 'Temporary', 'Internship', 'Customer Service', NULL),
  ('A11', 'Kylie', 'Gonzalez', NULL, NULL, NULL, NULL, '800-000-0011', 'active11@employee.com', '2020-09-16', NULL, 'Permanent', NULL, 'Customer Service', NULL),
  ('A12', 'Liz', 'Anderson', NULL, NULL, NULL, NULL, '800-000-0012', 'active12@employee.com', '2020-11-11', NULL, 'Permanent', NULL, 'Operations', NULL),
  ('A13', 'Michael', 'Thomas', NULL, NULL, NULL, NULL, '800-000-0013', 'active13@employee.com', '2021-02-09', NULL, 'Permanent', NULL, 'Customer Service', NULL),
  ('A14', 'Nelson', 'Taylor', NULL, NULL, NULL, NULL, '800-000-0014', 'active14@employee.com', '2021-04-25', NULL, 'Permanent', NULL, 'Operations', NULL),
  ('A15', 'Olivia', 'Moore', NULL, NULL, NULL, NULL, '800-000-0015', 'active15@employee.com', '2021-05-31', NULL, 'Permanent', NULL, 'Sales', NULL),
  -- 5 formers
  ('F01', 'Patrick', 'Martin', NULL, NULL, NULL, NULL, '800-000-0016', 'former01@employee.com', '2020-01-21', '2025-07-04', 'Permanent', NULL, 'Customer Service', NULL),
  ('F02', 'Quinn', 'Lee', NULL, NULL, NULL, NULL, '800-000-0017', 'former02@employee.com', '2020-03-03', '2021-12-18', 'Permanent', NULL, 'Customer Service', NULL),
  ('F03', 'Rosaline', 'Thompson', NULL, NULL, NULL, NULL, '800-000-0018', 'former03@employee.com', '2020-01-11', '2023-04-05', 'Permanent', NULL, 'Sales', NULL),
  ('F04', 'Simon', 'Harris', NULL, NULL, NULL, NULL, '800-000-0019', 'former04@employee.com', '2020-05-15', '2025-09-15', 'Temporary', 'Internship', 'Operations', NULL),
  ('F05', 'Terry', 'Clark', NULL, NULL, NULL, NULL, '800-000-0020', 'former05@employee.com', '2020-02-24', '2024-06-21', 'Permanent', NULL, 'Human Resources', NULL);

INSERT INTO Customers
VALUES 
  -- 6 people
  ('C01', 'Una', 'Carter', NULL, NULL, NULL, NULL, '800-001-0000', 'cust01@customer.com'),
  ('C02', 'Victor', 'Hall', NULL, NULL, NULL, NULL, '800-002-0000', 'cust02@customer.com'),
  ('C03', 'William', 'Smith', NULL, NULL, NULL, NULL, '800-003-0000', 'cust03@customer.com'),
  ('C04', 'Xavier', 'Johnson', NULL, NULL, NULL, NULL, '800-004-0000', 'cust04@customer.com'),
  ('C05', 'Yale', 'Davis', NULL, NULL, NULL, NULL, '800-005-0000', 'cust05@customer.com'),
  ('C06', 'Zoey', 'Jones', NULL, NULL, NULL, NULL, '800-006-0000', 'cust06@customer.com');

INSERT INTO Orders
VALUES 
  -- 18 orders
  ('O01', 'C01', '2020-05-01', '2020-05-11'),
  ('O02', 'C01', '2020-03-08', '2020-03-12'),
  ('O03', 'C01', '2021-04-04', '2021-04-11'),
  ('O04', 'C02', '2024-02-29', '2024-03-04'),
  ('O05', 'C02', '2025-12-27', '2026-01-03'),
  ('O06', 'C02', '2026-10-12', NULL),
  ('O07', 'C03', '2024-11-04', '2024-11-18'),
  ('O08', 'C03', '2023-07-31', '2023-08-10'),
  ('O09', 'C03', '2024-06-07', '2024-06-21'),
  ('O10', 'C04', '2024-02-17', '2024-02-24'),
  ('O11', 'C04', '2025-01-23', '2025-01-31'),
  ('O12', 'C04', '2025-09-12', '2025-10-01'),
  ('O13', 'C05', '2025-05-25', '2025-05-31'),
  ('O14', 'C05', '2026-03-01', '2026-03-11'),
  ('O15', 'C05', '2026-06-01', NULL),
  ('O16', 'C06', '2024-03-22', '2024-05-01'),
  ('O17', 'C06', '2024-11-19', '2024-12-01'),
  ('O18', 'C06', '2026-08-01', NULL);

INSERT INTO Inventory
VALUES 
  -- 10 items for sale
  ('I01', 'Bird feeder A', NULL, NULL, 15, 23, DEFAULT, NULL),
  ('I02', 'Bird feeder B', NULL, NULL, 15, 30, DEFAULT, NULL),
  ('I03', 'Bird feeder C', NULL, NULL, 15, 14, DEFAULT, NULL),
  ('I04', 'Chicken Coop A', NULL, NULL, 10, 17, DEFAULT, NULL),
  ('I05', 'Chicken Coop B', NULL, NULL, 10, 15, DEFAULT, NULL),
  ('I06', 'Chicken Coop C', NULL, NULL, 5, 2, DEFAULT, NULL),
  ('I07', 'Birdhouse A', NULL, NULL, 20, 14, DEFAULT, NULL),
  ('I08', 'Birdhouse B', NULL, NULL, 20, 24, DEFAULT, NULL),
  ('I09', 'Birdhouse C', NULL, NULL, 20, 21, DEFAULT, NULL),
  ('I10', 'Birdhouse D', NULL, NULL, 20, 27, DEFAULT, NULL);

INSERT INTO OrderLine
VALUES 
  -- 19 ordered items
  ('O01', 'I01', 14.99, 2, DEFAULT, 'SHIPPED'),
  ('O02', 'I08', 99.99, 1, DEFAULT, 'SHIPPED'),
  ('O03', 'I07', 14.99, 2, DEFAULT, 'SHIPPED'),
  ('O04', 'I10', 57.49, 1, DEFAULT, 'SHIPPED'),
  ('O05', 'I03', 119.99, 1, DEFAULT, 'SHIPPED'),
  ('O06', 'I06', 1099.99, 1, DEFAULT, 'PENDING'),
  ('O06', 'I02', 59.99, 2, DEFAULT, 'SHIPPED'),
  ('O07', 'I04', 144.49, 1, DEFAULT, 'SHIPPED'),
  ('O08', 'I09', 129.99, 1, DEFAULT, 'SHIPPED'),
  ('O09', 'I03', 119.99, 1, DEFAULT, 'SHIPPED'),
  ('O10', 'I05', 559.99, 2, DEFAULT, 'SHIPPED'),
  ('O11', 'I04', 144.49, 2, DEFAULT, 'SHIPPED'),
  ('O12', 'I02', 59.99, 1, DEFAULT, 'SHIPPED'),
  ('O13', 'I01', 14.99, 2, DEFAULT, 'SHIPPED'),
  ('O14', 'I08', 99.99, 1, DEFAULT, 'SHIPPED'),
  ('O15', 'I07', 14.99, 3, DEFAULT, 'PENDING'),
  ('O16', 'I06', 1099.99, 1, DEFAULT, 'SHIPPED'),
  ('O17', 'I10', 57.49, 1, DEFAULT, 'SHIPPED'),
  ('O18', 'I07', 14.99, 2, DEFAULT, 'PENDING');

INSERT INTO Shippers
VALUES
  -- 3 companies
  (1, 'USPS', 'Noah Long', '800-001-0001', 'shippera@company.com', NULL, NULL, NULL),
  (2, 'FedEx', 'Sophia Brooks', '800-002-0002', 'shipperb@company.com', NULL, NULL, NULL),
  (3, 'Amazon', 'Robert Gray', '800-003-0003', 'shipperc@company.com', NULL, NULL, NULL);

INSERT INTO Shipment
VALUES
  -- 18 shipments
  ('SM01', 'O03', 2, NULL, NULL, NULL, NULL, NULL),
  ('SM02', 'O05', 3, NULL, NULL, NULL, NULL, NULL),
  ('SM03', 'O11', 2, NULL, NULL, NULL, NULL, NULL),
  ('SM04', 'O04', 3, NULL, NULL, NULL, NULL, NULL),
  ('SM05', 'O10', 3, NULL, NULL, NULL, NULL, NULL),
  ('SM06', 'O13', 1, NULL, NULL, NULL, NULL, NULL),
  ('SM07', 'O01', 1, NULL, NULL, NULL, NULL, NULL),
  ('SM08', 'O08', 3, NULL, NULL, NULL, NULL, NULL),
  ('SM09', 'O09', 1, NULL, NULL, NULL, NULL, NULL),
  ('SM10', 'O18', 2, NULL, NULL, NULL, NULL, NULL),
  ('SM11', 'O07', 2, NULL, NULL, NULL, NULL, NULL),
  ('SM12', 'O17', 1, NULL, NULL, NULL, NULL, NULL),
  ('SM13', 'O15', 2, NULL, NULL, NULL, NULL, NULL),
  ('SM14', 'O02', 3, NULL, NULL, NULL, NULL, NULL),
  ('SM15', 'O06', 3, NULL, NULL, NULL, NULL, NULL),
  ('SM16', 'O12', 3, NULL, NULL, NULL, NULL, NULL),
  ('SM17', 'O09', 1, NULL, NULL, NULL, NULL, NULL),
  ('SM18', 'O16', 3, NULL, NULL, NULL, NULL, NULL);

INSERT INTO Packaging
VALUES
  -- 18 packages
  ('SM01', 1, 'A03', '2020-05-11'),
  ('SM02', 2, 'F01', '2020-03-12'),
  ('SM03', 3, 'F05', '2021-04-11'),
  ('SM04', 4, 'A11', '2024-03-04'),
  ('SM05', 5, 'A09', '2026-01-03'),
  ('SM06', 6, 'A01', NULL),
  ('SM07', 7, 'F01', '2024-11-18'),
  ('SM08', 8, 'A05', '2023-08-10'),
  ('SM09', 9, 'A02', '2024-06-21'),
  ('SM10', 10, 'A14', '2024-02-24'),
  ('SM11', 11, 'F04', '2025-01-31'),
  ('SM12', 12, 'A08', '2025-10-01'),
  ('SM13', 13, 'A05', '2025-05-31'),
  ('SM14', 14, 'A12', '2026-03-11'),
  ('SM15', 15, 'A07', NULL),
  ('SM16', 16, 'A10', '2024-05-01'),
  ('SM17', 17, 'A06', '2024-12-01'),
  ('SM18', 18, 'A04', NULL);