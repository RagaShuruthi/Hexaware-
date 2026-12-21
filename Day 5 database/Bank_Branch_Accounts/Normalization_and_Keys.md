# Set 2 – Bank Branch Accounts and Customer Activity

## 1. Normalisation to 3NF / BCNF

The original wide sheet contains customer details, address, account number, account type, branch, relationship manager, balance and transaction text.

### 1NF – First Normal Form
- Each column contains one value.
- Repeating customer addresses and transaction activity are not stored as lists in one cell.
- Each row can be identified by a key.

### 2NF – Second Normal Form
- Customer address details are moved to CustomerAddresses.
- CustomerAddresses uses the composite primary key (CustomerID, AddressType).
- AddressLine, City, StateName and PostalCode depend on the complete composite key.

### 3NF – Third Normal Form
- Customer details are stored in Customers.
- Branch details are stored in Branches.
- Relationship manager details are stored in RelationshipManagers.
- Account details are stored in Accounts.
- Address details are stored in CustomerAddresses.
- Non-key attributes depend on the key, the whole key and nothing but the key.

### BCNF
In each table, every determinant is a candidate key:
- Customers: CustomerID and Email.
- Branches: BranchID and IFSCCode.
- RelationshipManagers: ManagerID and ManagerEmail.
- Accounts: AccountID and AccountNumber.
- CustomerAddresses: (CustomerID, AddressType).

## 2. Candidate and composite keys

| Table | Primary key | Other candidate key / composite key |
|---|---|---|
| Customers | CustomerID | Email |
| CustomerAddresses | (CustomerID, AddressType) | Composite primary key |
| Branches | BranchID | IFSCCode |
| RelationshipManagers | ManagerID | ManagerEmail |
| Accounts | AccountID | AccountNumber |

## 3. Relationships
- One customer can have many accounts.
- One customer can have multiple address types.
- One branch can maintain many accounts.
- One relationship manager can manage many accounts.

## 4. Cascading rules and justification
- CustomerAddresses uses ON DELETE CASCADE. When a customer is deleted, their address rows are no longer useful and are deleted automatically.
- Accounts uses the default NO ACTION behavior for its customer, branch and manager foreign keys. This prevents deleting a customer, branch or manager while accounts still refer to them.
- No ON UPDATE CASCADE is needed because IDENTITY primary keys are not normally changed.

## 5. Why MongoDB is suitable for customer activity logs
Customer activity logs can contain different event details, such as login device, transfer information, balance checks and logout information. These details can vary from one event to another. MongoDB stores these records as flexible documents, so fields can differ between event types. A capped collection also keeps the collection within a configured size and automatically removes older records when its limit is reached.
