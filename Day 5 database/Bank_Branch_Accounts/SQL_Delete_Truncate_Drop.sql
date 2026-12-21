USE BankBranchDB;
GO

-- DELETE: removes selected rows; identity value is not reset
CREATE TABLE DeleteTest (
    TestID INT IDENTITY(1,1) PRIMARY KEY,
    TestName VARCHAR(30)
);

INSERT INTO DeleteTest (TestName) VALUES ('One'), ('Two'), ('Three');
SELECT * FROM DeleteTest;

DELETE FROM DeleteTest WHERE TestID = 2;
INSERT INTO DeleteTest (TestName) VALUES ('Four');
SELECT * FROM DeleteTest;
-- The new row receives TestID 4.

-- TRUNCATE: removes all rows and resets identity
CREATE TABLE TruncateTest (
    TestID INT IDENTITY(1,1) PRIMARY KEY,
    TestName VARCHAR(30)
);

INSERT INTO TruncateTest (TestName) VALUES ('One'), ('Two'), ('Three');
SELECT * FROM TruncateTest;

TRUNCATE TABLE TruncateTest;
INSERT INTO TruncateTest (TestName) VALUES ('After truncate');
SELECT * FROM TruncateTest;
-- The new row receives TestID 1.

-- ROLLBACK: TRUNCATE can be rolled back in SQL Server
BEGIN TRANSACTION;
TRUNCATE TABLE TruncateTest;
ROLLBACK TRANSACTION;

SELECT * FROM TruncateTest;

-- DROP: removes the complete table, including its structure
CREATE TABLE DropTest (
    TestID INT IDENTITY(1,1) PRIMARY KEY,
    TestName VARCHAR(30)
);

INSERT INTO DropTest (TestName) VALUES ('Keep this row');
SELECT * FROM DropTest;

BEGIN TRANSACTION;
DROP TABLE DropTest;
ROLLBACK TRANSACTION;

SELECT * FROM DropTest;
-- The rollback restores the table and its row.
