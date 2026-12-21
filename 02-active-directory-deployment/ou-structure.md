# Organizational Unit Structure

The following OU structure was created under corp.ghost.test:

    corp.ghost.test
    └── ECORP
        ├── Users
        │   ├── IT
        │   ├── HR
        │   ├── Finance
        │   └── Employees
        ├── Groups
        ├── Workstations
        ├── Servers
        ├── Service Accounts
        └── Admin Accounts

The built-in Domain Controllers OU was retained. DC-JISS remains in that default OU.

OUs organize directory objects and provide scope for Group Policy and delegated administration. They are not the same as security groups: OUs are administrative containers, while security groups are used to assign permissions and rights.

Use Active Directory Users and Computers (dsa.msc) to inspect the structure.
