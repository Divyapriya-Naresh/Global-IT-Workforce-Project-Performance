import pandas as pd
import matplotlib.pyplot as plt

# Load CSV Files

attendance = pd.read_csv("attendance.csv", sep=";")
departments = pd.read_csv("departments.csv", sep=";")
employee_project = pd.read_csv("employee_project.csv", sep=";")
employees = pd.read_csv("employees.csv", sep=";")
performance_reviews = pd.read_csv("performance_reviews.csv", sep=";")
project_finances = pd.read_csv("project_finances.csv", sep=";")
projects = pd.read_csv("projects.csv", sep=";")
training = pd.read_csv("training.csv", sep=";")

# Display Employee Data

"""print(employees.head())

print("Employees:", employees.shape)
print("Departments:", departments.shape)
print("Attendance:", attendance.shape)
print("Employee Projects:", employee_project.shape)
print("Projects:", projects.shape)
print("Project Finances:", project_finances.shape)
print("Performance Reviews:", performance_reviews.shape)
print("Training:", training.shape)

# Employee Project Count

employee_utilization = employee_project.groupby("Employee_ID")["Project_ID"].count()

print("\nEMPLOYEE PROJECT COUNT")
print(employee_utilization)

# Total Employee Allocation

total_allocation = employee_project.groupby("Employee_ID")["Allocation_Percentage"].sum()

print("\nTOTAL EMPLOYEE ALLOCATION")
print(total_allocation)

# Identify Overallocated Employees

overallocated = total_allocation[total_allocation > 100]

print("\nOVERALLOCATED EMPLOYEES")
print(overallocated)

print("\nTotal Overallocated Employees:", len(overallocated))

# Employee Allocation with Names

employee_allocation = pd.merge(
    employees[["Employee_ID", "Employee_Name"]],
    total_allocation,
    on="Employee_ID"
)

print("\nEMPLOYEE ALLOCATION WITH NAMES")
print(employee_allocation)

# Employee Utilization Chart

plt.figure(figsize=(12, 6))

plt.bar(
    employee_allocation["Employee_Name"],
    employee_allocation["Allocation_Percentage"]
)

plt.title("Employee Project Allocation")
plt.xlabel("Employee Name")
plt.ylabel("Total Allocation Percentage")
plt.xticks(rotation=90)

plt.tight_layout()
plt.show()

# Employee Attrition Analysis

attrition_count = employees["Employment_Status"].value_counts()

print("\nEMPLOYEE ATTRITION STATUS")
print(attrition_count)

# Calculate Attrition Count

attrition = len(employees[employees["Employment_Status"] != "Active"])

print("\nTotal Employees:", len(employees))
print("Employees Left:", attrition)

# Check Project Date Columns

print("\nPROJECT DATE COLUMNS")
print(projects.columns)

# Project Status Analysis

project_status = projects["Project_Status"].value_counts()

print("\nPROJECT STATUS ANALYSIS")
print(project_status)

# Department Employee Strength

department_strength = employees.groupby("Department_ID")["Employee_ID"].count()

print("\nDEPARTMENT EMPLOYEE STRENGTH")
print(department_strength)"""

# Department-wise Project Allocation

employee_department = pd.merge(
    employees[["Employee_ID", "Department_ID"]],
    employee_project,
    on="Employee_ID"
)

department_allocation = employee_department.groupby("Department_ID")["Allocation_Percentage"].sum()

print("\nDEPARTMENT-WISE PROJECT ALLOCATION")
print(department_allocation)

# Department Allocation with Names

department_result = pd.merge(
    departments[["Department_ID", "Department_Name"]],
    department_allocation,
    on="Department_ID"
)

print("\nDEPARTMENT RESOURCE ANALYSIS")
print(department_result)

# Employee Performance Analysis

print("\nEMPLOYEE PERFORMANCE DATA")
print(performance_reviews.head())

# Average Employee Performance Score

employee_performance = performance_reviews.groupby("Employee_ID")["Performance_Score"].mean()

print("\nAVERAGE EMPLOYEE PERFORMANCE")
print(employee_performance)

# Overall Average Performance

overall_average = performance_reviews["Performance_Score"].mean()

print("\nOVERALL AVERAGE PERFORMANCE SCORE")
print(round(overall_average, 2))

# Calculate Total Employee Allocation

total_allocation = employee_project.groupby("Employee_ID")["Allocation_Percentage"].sum()

# Create Employee Allocation Table

employee_allocation = pd.merge(
    employees[["Employee_ID", "Employee_Name"]],
    total_allocation,
    on="Employee_ID"
)

# Create Employee Allocation Table

employee_allocation = pd.merge(
    employees[["Employee_ID", "Employee_Name"]],
    total_allocation,
    on="Employee_ID"
)

# Prepare All Analysis Results

# Employee Utilization
total_allocation = employee_project.groupby("Employee_ID")["Allocation_Percentage"].sum()

employee_allocation = pd.merge(
    employees[["Employee_ID", "Employee_Name"]],
    total_allocation,
    on="Employee_ID"
)

# Employee Attrition
attrition_count = employees["Employment_Status"].value_counts()

# Project Status
project_status = projects["Project_Status"].value_counts()

# Department Resource Analysis
employee_department = pd.merge(
    employees[["Employee_ID", "Department_ID"]],
    employee_project,
    on="Employee_ID"
)

department_allocation = employee_department.groupby("Department_ID")["Allocation_Percentage"].sum()

department_result = pd.merge(
    departments[["Department_ID", "Department_Name"]],
    department_allocation,
    on="Department_ID"
)

# Employee Performance
employee_performance = performance_reviews.groupby("Employee_ID")["Performance_Score"].mean()

# Export Analysis Results

employee_allocation.to_csv("employee_utilization_analysis.csv", index=False)

attrition_count.to_csv("employee_attrition_analysis.csv")

project_status.to_csv("project_status_analysis.csv")

department_result.to_csv("department_resource_analysis.csv", index=False)

employee_performance.to_csv("employee_performance_analysis.csv")

print("\nAll analysis results exported successfully!")
