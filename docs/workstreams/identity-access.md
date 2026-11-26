# Identity and Access Lifecycle

## Objective

Implement and document a repeatable identity lifecycle for a small organization. The workflow covers account creation, department assignment, access provisioning, MFA, verification, and offboarding.

## Business scenario

A new employee joins the organization and requires access based on their department. Access must be assigned through security groups and verified using a test account.

The IT team must be able to:

- Create a user account
- Place the user in the correct organizational unit
- Assign department security groups
- Apply the correct Group Policy settings
- Verify allowed and denied access
- Register MFA for cloud identity
- Disable and offboard the account safely

## On-premises identity implementation

### Active Directory structure

The lab uses a department-based organizational structure:

- Company root
  - IT
  - HR
  - Computers
  - Users
  - Servers

### Security groups

- `IT-Staff`
- `HR-Staff`

Security groups are used instead of assigning permissions directly to individual users.

### Access controls

- IT users receive access to IT resources
- HR users receive access to HR resources
- Users outside the department are denied access
- NTFS and SMB permissions are tested separately
- Group Policy is used for targeted drive mappings and endpoint settings

## Cloud identity implementation

A separate personal Microsoft Entra ID lab tenant is used for learning purposes.

The lab includes:

- Test user Alice Smith
- Test user Bob Jones
- `IT-Staff` cloud security group
- `HR-Staff` cloud security group
- Temporary password replacement at first sign-in
- Microsoft Authenticator registration testing
- No administrative roles assigned to test users

The NAIT tenant is not modified or used for administration practice.

## Standard onboarding workflow

1. Receive an approved onboarding request.
2. Confirm the employee name, department, manager, and start date.
3. Create the account in the correct identity system.
4. Assign the user to the appropriate department group.
5. Apply required policies and access.
6. Test access using the employee account.
7. Confirm that unauthorized department resources remain inaccessible.
8. Record the implementation and verification evidence.
9. Close the request after validation.

## Standard offboarding workflow

1. Receive an approved offboarding request.
2. Confirm the employee and effective time.
3. Disable the account.
4. Remove active group access where required.
5. Revoke cloud sessions and MFA methods where applicable.
6. Preserve required files according to the retention plan.
7. Verify that sign-in and resource access are blocked.
8. Record the completion and evidence.
9. Close the request.

## Verification tests

| Test | Expected result | Status |
|---|---|---|
| User signs in with valid credentials | Sign-in succeeds | Planned |
| User receives department drive mapping | Correct drive is visible | Planned |
| User accesses assigned department share | Access allowed | Planned |
| User accesses another department share | Access denied | Planned |
| User signs in after account disablement | Sign-in blocked | Planned |
| Entra user changes temporary password | Password change succeeds | In progress |
| Entra user registers Microsoft Authenticator | MFA method appears in security info | In progress |

## Evidence to collect

- Sanitized AD user and group screenshots
- Group membership output
- Allowed and denied share-access tests
- GPO application verification
- Entra user and group screenshots
- MFA registration confirmation
- osTicket onboarding request
- osTicket offboarding request
- Verification notes and timestamps

## Security considerations

- Use group-based access instead of direct permissions
- Follow least privilege
- Do not assign administrative roles to test users
- Do not store passwords or MFA codes in documentation
- Use a separate lab tenant for cloud identity practice
- Verify access after every provisioning or removal change

## Interview explanation

I designed the identity workflow around least privilege and repeatability. A user is placed into the correct organizational unit, assigned to a department security group, and receives access through group-based permissions. I verify both the access that should work and the access that should be denied. For cloud identity, I practiced creating test users, assigning groups, changing temporary passwords, and registering MFA in a separate lab tenant.

## Completed validation

### Alice Smith

- Signed in successfully as an IT user
- Received the `I:` IT department drive
- `Corp_Mapped_Drives` applied successfully
- Membership in `IT-Staff` was confirmed

### Bob Jones

- Signed in successfully as an HR user
- Received the `H:` HR department drive
- Did not receive the `I:` IT drive
- Group Policy applied the correct department mapping

### Result

Department-based access provisioning worked as designed. Users received the drive mapping associated with their security group, demonstrating Group Policy preferences, security-group targeting, and least-privilege access.

Status: Verified
