# Aneka Task Scheduling System - AI Prompt

You are an Expert C# .NET Cloud Architect specializing in distributed computing and the Aneka Cloud Application Platform. I need you to generate a fully complete, production-ready project for an **Aneka Task Scheduling System** on Windows. 

Please act as a Senior Developer and output the full solution step-by-step. Do NOT use fake placeholders, pseudo-code, or omissions like `// implementation goes here`. All code files must be provided with complete, compilable logic.

Here are the exhaustive requirements you must cover in your response:

## 1. Project Architecture & System Design
Provide a detailed architectural overview of the system. Explain how the Frontend Dashboard communicates with the Backend Scheduler, how tasks are enqueued in the Database, and how the Backend Scheduler dispatches these tasks to the Aneka Master Node via the Aneka SDK. Describe the flow of data from task creation to execution and result retrieval.

## 2. Complete Folder Structure
Provide the explicit tree-view folder structure for the Visual Studio Solution (e.g., `AnekaTaskScheduler.sln`). Delineate between the Presentation Layer (WPF/WinForms), Business Logic (Scheduler, Aneka Connectors), and Data Access Layer.

## 3. Aneka SDK Setup & Prerequisites
State the exact prerequisites for this project. 
- Mention the target .NET Framework/Core version.
- Explain exactly which Aneka DLLs must be referenced (e.g., `Aneka.dll`, `Aneka.Tasks.dll`, `Aneka.MapReduce.dll`).
- Provide the XML for `App.config` or JSON for `appsettings.json` which should store the Aneka Master node IP, Port, and Database Connection String.

## 4. Database Setup & Task Queue 
We need a local database (SQLite is preferred) to persist tasks before they are picked up.
- Provide the SQL schema/script to create the `Tasks` table (Columns: Id, TaskName, TaskType, Status, Payload, Result, CreatedAt, CompletedAt).
- Provide the complete C# Data Access code (`DatabaseManager.cs`) using Dapper or Entity Framework to Create, Read, Update, and Delete task records.

## 5. Backend Scheduler Logic
Provide the complete `Scheduler.cs` code.
- This class must run a background loop that polls the SQLite database for "Pending" tasks.
- It must route tasks to the appropriate Aneka connector based on their `TaskType`.
- Implement robust error handling and task state updates (Pending -> Running -> Completed/Failed).

## 6. Aneka Connectors & Programming Models
Provide the full C# code for connecting to Aneka and submitting the three specific types of tasks. You must implement the following files:
- **`AnekaConnectionFactory.cs`**: Code to authenticate and establish a connection to the Aneka Cloud using `ConfigurationManager`.
- **`ThreadModelConnector.cs`**: Implement a task submission using the **Aneka Thread Programming Model**. Provide the custom thread class `MyThreadTask` and the submission logic.
- **`MapReduceModelConnector.cs`**: Implement a task submission using the **Aneka MapReduce Programming Model**. Provide a concrete `Mapper` class, a `Reducer` class, and the submission wrapper.
- **`ParameterSweepConnector.cs`**: Implement a task submission using the **Aneka Parameter Sweep Model**. Define the parameter space constraints, sweep task, and submission logic.

## 7. Frontend Dashboard (WPF or Windows Forms)
Design and provide the full code for a Windows desktop dashboard.
- Provide the XAML (if WPF) or Designer.cs (if WinForms) code for a modern layout containing:
  - A form to submit a new task (Input Payload, Dropdown for Task Type: Thread/MapReduce/Sweep).
  - A datagrid/table displaying the live Task Queue and current statuses.
  - A text area for real-time system logs.
- Provide the complete Code-Behind (`MainWindow.xaml.cs`) that wires up the UI buttons to the Database and the Backend Scheduler. Include UI threading best-practices (using `Dispatcher` or `Invoke`) to update the UI from background events.

## 8. Connecting to the Aneka Node
Give step-by-step instructions on how the developer should configure the local Aneka Cloud Management Studio to act as the Master and Worker nodes for this application. Mention specific ports (e.g., 9090) and security/authentication settings required to allow our C# application to connect successfully.

## 9. Final Demo Walkthrough
Write out a step-by-step testing script that a developer can follow to run the application, starting from launching the Aneka daemon to clicking "Submit" on the various task models, and what they should expect to see inside the Aneka Management UI vs our custom Dashboard.

---
**Final Reminder:** You are building this project for a developer. Provide 100% of the C# code, config files, and XAML required so they can copy-paste it directly into a new Visual Studio solution and hit F5 with minimal manual tweaking.
