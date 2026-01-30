# Case Creation Sequence Diagram

> This diagram shows the sequence of interactions when an Immigration Officer creates a new case in the AWS Microservices Project platform.

## Use Case: UC-01 - Create New Immigration Case

---

## Sequence Diagram

```mermaid
%%{init: {'theme': 'base', 'themeVariables': { 'background': '#FAFAFA', 'primaryColor': '#3B82F6', 'primaryTextColor': '#1E3A5F', 'primaryBorderColor': '#1D4ED8', 'secondaryColor': '#F1F5F9', 'secondaryTextColor': '#1E3A5F', 'secondaryBorderColor': '#94A3B8', 'tertiaryColor': '#FFFFFF', 'lineColor': '#64748B', 'fontFamily': 'Arial', 'noteBkgColor': '#3B82F6', 'noteTextColor': '#FFFFFF', 'noteBorderColor': '#1D4ED8', 'actorBkg': '#22C55E', 'actorBorder': '#16A34A', 'actorTextColor': '#FFFFFF', 'actorLineColor': '#64748B', 'signalColor': '#64748B', 'signalTextColor': '#1E3A5F', 'labelBoxBkgColor': '#F1F5F9', 'labelBoxBorderColor': '#94A3B8', 'labelTextColor': '#1E3A5F', 'loopTextColor': '#1E3A5F', 'activationBorderColor': '#3B82F6', 'activationBkgColor': '#DBEAFE', 'sequenceNumberColor': '#FFFFFF'}}}%%

sequenceDiagram
    autonumber

    participant Officer as 👤 Immigration<br/>Officer
    participant UI as 🖥️ Angular<br/>Frontend
    participant GW as 🚪 API<br/>Gateway
    participant Case as 📋 Case<br/>Management API
    participant Doc as 📄 Document<br/>Processing API
    participant DB as 🗄️ Aurora<br/>PostgreSQL
    participant S3 as 📦 Amazon S3
    participant SNS as 📢 Amazon SNS

    Note over Officer,SNS: UC-01: Create New Immigration Case

    rect rgb(220, 252, 231)
        Note right of Officer: Step 1: Initiate Case Creation
        Officer->>+UI: Click "New Case"
        UI->>UI: Display case creation wizard
    end

    rect rgb(219, 234, 254)
        Note right of Officer: Step 2: Enter Case Details
        Officer->>UI: Enter applicant information
        Officer->>UI: Select visa type (H-1B)
        Officer->>UI: Upload supporting documents
        Officer->>UI: Click "Submit Case"
        UI->>UI: Validate form data
    end

    rect rgb(254, 215, 170)
        Note right of UI: Step 3: API Processing
        UI->>+GW: POST /api/cases
        Note right of GW: JWT Token Validated ✓
        GW->>+Case: Forward request
        Case->>Case: Validate case data
        Case->>Case: Generate case number<br/>BH-2026-00001
    end

    rect rgb(233, 213, 255)
        Note right of Case: Step 4: Persist Data
        Case->>+DB: BEGIN TRANSACTION
        Case->>DB: INSERT case record
        Case->>DB: INSERT applicant record
        Case->>DB: INSERT timeline event
        DB-->>-Case: Committed ✓
    end

    rect rgb(252, 231, 243)
        Note right of Case: Step 5: Store Documents
        Case->>+Doc: POST /api/documents/upload
        Doc->>+S3: PutObject (passport.pdf)
        S3-->>-Doc: s3://bucket/docs/abc123
        Doc->>Doc: Store metadata in DynamoDB
        Doc-->>-Case: Document IDs returned
        Case->>DB: UPDATE case with doc refs
    end

    rect rgb(207, 250, 254)
        Note right of Case: Step 6: Notify
        Case->>+SNS: Publish "CaseCreated"
        SNS-->>-Case: Message ID ✓
    end

    rect rgb(220, 252, 231)
        Note right of Case: Step 7: Response
        Case-->>-GW: 201 Created
        GW-->>-UI: Case details JSON
        UI->>UI: Navigate to case detail
        UI-->>-Officer: Display confirmation
    end

    Note over Officer,SNS: ✅ Case BH-2026-00001 created successfully!
```

---

## Diagram Key

| Symbol | Meaning                          |
| ------ | -------------------------------- |
| 👤      | Human actor                      |
| 🖥️      | Frontend application             |
| 🚪      | API Gateway (entry point)        |
| 📋      | Case Management microservice     |
| 📄      | Document Processing microservice |
| 🗄️      | PostgreSQL database              |
| 📦      | S3 storage                       |
| 📢      | SNS notification service         |

## Color Legend

| Color    | Phase                   |
| -------- | ----------------------- |
| 🟢 Green  | User interaction        |
| 🔵 Blue   | Data entry / Validation |
| 🟠 Orange | API processing          |
| 🟣 Purple | Database operations     |
| 🔴 Pink   | Document storage        |
| 🔵 Cyan   | Notifications           |

---

## Notes

### Success Scenario
1. Officer logs into the AWS Microservices Project portal
2. Navigates to "New Case" wizard
3. Enters applicant personal information
4. Selects visa type (H-1B, L-1, EB-5, etc.)
5. Uploads required documents (passport, I-94, etc.)
6. Submits the case
7. System validates, persists, and confirms creation

### Performance
- Expected response time: < 2 seconds
- Document upload: Multipart with progress indicator
- Case number format: `BH-{YEAR}-{SEQUENCE:5}`
