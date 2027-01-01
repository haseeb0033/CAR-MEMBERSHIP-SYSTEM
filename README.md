# Car Membership System

## Live demo

[Open the live demo](https://haseeb0033.github.io/CAR-MEMBERSHIP-SYSTEM/)

Docs-only browser port of plan costs/durations and synthetic registration/list/search workflow. Verified duplicate rejection and search. No database, authentication, payment or personal details.

A Java Swing and MySQL demo for parking desks. Register a vehicle, list memberships or search by plate, name or model. The form displays plan prices and durations. It does not process payments or enforce expiry.

## Installation and setup

Clone the repository and open its folder:

```bash
git clone https://github.com/haseeb0033/CAR-MEMBERSHIP-SYSTEM.git
cd CAR-MEMBERSHIP-SYSTEM
```

## Run locally

Use JDK 17, MySQL 8 and [MySQL Connector/J](https://dev.mysql.com/downloads/connector/j/). For a fresh database, run the following in Bash from the project directory.

```bash
mysql -u root -p < schema.sql
javac CarMembershipApp.java
export DB_USER=parking_demo
read -rsp "Database password " DB_PASS && export DB_PASS
read -rsp "Demo admin password " ADMIN_PASSWORD && export ADMIN_PASSWORD
java -cp ".:/path/to/mysql-connector-j.jar" CarMembershipApp
```

Create the parking_demo database user with SELECT and INSERT on car_membership.members before launching. Replace the jar path with your downloaded driver. On Windows use a semicolon between classpath entries. DB_URL defaults to jdbc:mysql://localhost:3306/car_membership. Omit ADMIN_PASSWORD for search only.

Try adding a fictional Basic member with plate DEMO-01, then search for DEMO-01 in user mode. The supplied schema rejects duplicate plates.

Use synthetic data only. The local password prompt protects the admin screen, but users share database credentials and search displays contact information. A real deployment needs server-side authorization and restricted access to personal data.

## Expected results (synthetic example)

| Step | Expected result |
|---|---|
| Start → Admin, with the configured demo password | Membership entry form appears. |
| Fill every field with fictional data and select Basic | The price and duration fields are populated. No payment is made. |
| Add a member with plate `DEMO-01` | A successful database insert shows “Member added successfully!”. |
| Switch to User → License Plate → `DEMO-01` | A Search Results dialog displays the matching member. |
| Search a nonexistent plate | “No members found.” appears. |
| Add the same plate again | The unique constraint in `schema.sql` rejects the duplicate. |

These checks describe expected behavior from the Swing implementation and schema, not a freshly measured database test. Use only dummy names, contact details and account numbers.

## App Screenshots
- Here are some screenshots of the app in action:

**Welcome Page :** 




![1](https://github.com/user-attachments/assets/62e1aded-5cc9-456a-9698-fbb83f64275f)





**Login Page**


![2](https://github.com/user-attachments/assets/e5e57897-fb4e-479d-8d11-194553eb2064)




**Admin Dashboard**




![3](https://github.com/user-attachments/assets/1f7ed5e2-c229-4891-997d-e5325856a886)






**User Search Page**




![4](https://github.com/user-attachments/assets/ccc2a6fd-c5d6-4dc5-ab1a-1f28a9cff642)
