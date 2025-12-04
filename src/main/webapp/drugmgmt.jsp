<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@page import="com.hospital.models.Employee"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>MediCare Hub Admin | Dashboard</title>
    
    <!-- Font Awesome -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    
    <!-- Bootstrap 5 -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0-alpha1/dist/css/bootstrap.min.css" rel="stylesheet">
    
    <!-- Chart.js for Analytics -->
    <script src="https://cdn.jsdelivr.net/npm/chart.js"></script>
    
    <!-- Custom Styles -->
    <style>
        :root {
            --primary-blue: #0d6efd;
            --light-blue: #e7f1ff;
            --dark-blue: #052c65;
            --accent-teal: #20c997;
            --sidebar-width: 260px;
        }
        
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background-color: #f8f9fa;
            overflow-x: hidden;
        }
        
        /* Sidebar Styling */
        .sidebar {
            width: var(--sidebar-width);
            height: 100vh;
            position: fixed;
            top: 0;
            left: 0;
            background: linear-gradient(180deg, var(--dark-blue) 0%, #0a1f44 100%);
            color: white;
            padding-top: 20px;
            z-index: 1000;
            box-shadow: 2px 0 10px rgba(0,0,0,0.1);
            transition: transform 0.3s ease;
        }
        
        .sidebar-brand {
            padding: 0 20px 30px;
            border-bottom: 1px solid rgba(255,255,255,0.1);
            margin-bottom: 20px;
        }
        
        .sidebar-brand h3 {
            font-weight: 700;
            margin-bottom: 0;
        }
        
        .sidebar-brand .hospital-icon {
            font-size: 1.8rem;
            color: var(--accent-teal);
            margin-right: 10px;
        }
        
        .nav-link {
            color: rgba(255,255,255,0.8);
            padding: 12px 20px;
            margin: 5px 15px;
            border-radius: 8px;
            transition: all 0.3s;
        }
        
        .nav-link:hover, .nav-link.active {
            color: white;
            background-color: rgba(255,255,255,0.1);
        }
        
        .nav-link i {
            width: 24px;
            text-align: center;
            margin-right: 10px;
        }
        
        .nav-link.active {
            background-color: var(--primary-blue);
        }
        
        /* Main Content Area */
        .main-content {
            margin-left: var(--sidebar-width);
            padding: 20px;
            min-height: 100vh;
            transition: margin-left 0.3s ease;
        }
        
        /* Top Navigation */
        .top-nav {
            background-color: white;
            padding: 15px 25px;
            border-radius: 10px;
            box-shadow: 0 2px 10px rgba(0,0,0,0.05);
            margin-bottom: 25px;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }
        
        .user-profile {
            display: flex;
            align-items: center;
        }
        
        .user-avatar {
            width: 40px;
            height: 40px;
            border-radius: 50%;
            background-color: var(--primary-blue);
            color: white;
            display: flex;
            align-items: center;
            justify-content: center;
            margin-right: 10px;
            font-weight: bold;
        }
        
        .user-info h6 {
            margin-bottom: 0;
            font-weight: 600;
        }
        
        .user-info small {
            color: #6c757d;
        }
        
        /* Stats Cards */
        .stats-card {
            background-color: white;
            border-radius: 10px;
            padding: 20px;
            box-shadow: 0 3px 15px rgba(0,0,0,0.05);
            margin-bottom: 25px;
            transition: transform 0.3s;
            border-left: 4px solid var(--primary-blue);
        }
        
        .stats-card:hover {
            transform: translateY(-5px);
        }
        
        .stats-card.patients {
            border-left-color: #0d6efd;
        }
        
        .stats-card.doctors {
            border-left-color: #20c997;
        }
        
        .stats-card.appointments {
            border-left-color: #fd7e14;
        }
        
        .stats-card.revenue {
            border-left-color: #dc3545;
        }
        
        .stats-icon {
            font-size: 2.5rem;
            color: var(--primary-blue);
            margin-bottom: 15px;
        }
        
        .stats-value {
            font-size: 2rem;
            font-weight: 700;
            margin-bottom: 5px;
        }
        
        .stats-label {
            color: #6c757d;
            font-size: 0.9rem;
        }
        
        .stats-change {
            font-size: 0.85rem;
            margin-top: 10px;
        }
        
        .stats-change.positive {
            color: #198754;
        }
        
        .stats-change.negative {
            color: #dc3545;
        }
        
        /* Chart Container */
        .chart-container {
            background-color: white;
            border-radius: 10px;
            padding: 25px;
            box-shadow: 0 3px 15px rgba(0,0,0,0.05);
            margin-bottom: 25px;
            height: 100%;
        }
        
        .chart-title {
            font-weight: 600;
            margin-bottom: 20px;
            color: var(--dark-blue);
        }
        
        /* Recent Activity & Quick Actions */
        .activity-card, .quick-actions-card {
            background-color: white;
            border-radius: 10px;
            padding: 25px;
            box-shadow: 0 3px 15px rgba(0,0,0,0.05);
            height: 100%;
        }
        
        .activity-item {
            padding: 15px 0;
            border-bottom: 1px solid #eee;
            display: flex;
            align-items: center;
        }
        
        .activity-item:last-child {
            border-bottom: none;
        }
        
        .activity-icon {
            width: 40px;
            height: 40px;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            margin-right: 15px;
            color: white;
        }
        
        .activity-icon.admission {
            background-color: #0d6efd;
        }
        
        .activity-icon.appointment {
            background-color: #20c997;
        }
        
        .activity-icon.lab {
            background-color: #fd7e14;
        }
        
        .activity-icon.pharmacy {
            background-color: #6f42c1;
        }
        
        .activity-details h6 {
            margin-bottom: 2px;
            font-size: 0.95rem;
        }
        
        .activity-details small {
            color: #6c757d;
        }
        
        /* Quick Actions */
        .quick-action-btn {
            display: flex;
            flex-direction: column;
            align-items: center;
            justify-content: center;
            padding: 20px 10px;
            border-radius: 10px;
            background-color: #f8f9fa;
            border: 1px solid #e9ecef;
            transition: all 0.3s;
            text-decoration: none;
            color: #495057;
            margin-bottom: 15px;
        }
        
        .quick-action-btn:hover {
            background-color: var(--light-blue);
            border-color: var(--primary-blue);
            color: var(--primary-blue);
            transform: translateY(-3px);
        }
        
        .quick-action-icon {
            font-size: 1.8rem;
            margin-bottom: 10px;
            color: var(--primary-blue);
        }
        
        /* Table Styling */
        .data-table {
            background-color: white;
            border-radius: 10px;
            overflow: hidden;
            box-shadow: 0 3px 15px rgba(0,0,0,0.05);
        }
        
        .table-header {
            background-color: var(--light-blue);
            padding: 15px 25px;
            border-bottom: 1px solid #dee2e6;
        }
        
        /* Responsive */
        @media (max-width: 992px) {
            .sidebar {
                transform: translateX(-100%);
            }
            
            .main-content {
                margin-left: 0;
            }
            
            .sidebar.show {
                transform: translateX(0);
            }
            
            .navbar-toggler {
                display: block;
            }
        }
        
        /* Notification Styles */
        .notification-success {
            background-color: #d1e7dd;
            color: #0f5132;
            border-left: 4px solid #198754;
        }
        
        .notification-error {
            background-color: #f8d7da;
            color: #842029;
            border-left: 4px solid #dc3545;
        }
        
        .notification {
            padding: 15px 20px;
            border-radius: 8px;
            margin-bottom: 20px;
            display: flex;
            align-items: center;
            justify-content: space-between;
            animation: slideIn 0.5s ease;
        }
        
        @keyframes slideIn {
            from { transform: translateY(-20px); opacity: 0; }
            to { transform: translateY(0); opacity: 1; }
        }
    </style>
</head>
<body>
    <!-- Sidebar -->
    <div class="sidebar" id="sidebar">
        <div class="sidebar-brand">
            <h3><i class="fas fa-hospital-alt hospital-icon"></i> MediCare Hub</h3>
            <small class="text-muted">Hospital Management System</small>
        </div>
        
        <ul class="nav flex-column">
            <li class="nav-item">
                <a class="nav-link active" href="#">
                    <i class="fas fa-tachometer-alt"></i> Dashboard
                </a>
            </li>
            <li class="nav-item">
                <a class="nav-link" href="#">
                    <i class="fas fa-user-injured"></i> Patient Management
                </a>
            </li>
            <li class="nav-item">
                <a class="nav-link" href="#">
                    <i class="fas fa-user-md"></i> Doctor Schedule
                </a>
            </li>
            <li class="nav-item">
                <a class="nav-link" href="#">
                    <i class="fas fa-calendar-check"></i> Appointments
                </a>
            </li>
            <li class="nav-item">
                <a class="nav-link" href="#">
                    <i class="fas fa-prescription-bottle-alt"></i> Pharmacy
                </a>
            </li>
            <li class="nav-item">
                <a class="nav-link" href="#">
                    <i class="fas fa-file-medical"></i> Medical Records
                </a>
            </li>
            <li class="nav-item">
                <a class="nav-link" href="#">
                    <i class="fas fa-flask"></i> Laboratory
                </a>
            </li>
            <li class="nav-item">
                <a class="nav-link" href="#">
                    <i class="fas fa-dollar-sign"></i> Billing
                </a>
            </li>
            <li class="nav-item">
                <a class="nav-link" href="#">
                    <i class="fas fa-cog"></i> Settings
                </a>
            </li>
            <li class="nav-item mt-4">
                <a class="nav-link" href="index.jsp">
                    <i class="fas fa-sign-out-alt"></i> Logout
                </a>
            </li>
        </ul>
        
        <div class="sidebar-footer mt-auto p-3 text-center">
            <small class="text-muted">System v2.5.1</small><br>
            <small class="text-muted">Last updated: Today, 10:42 AM</small>
        </div>
    </div>

    <!-- Main Content -->
    <div class="main-content" id="mainContent">
        <!-- Top Navigation -->
        <nav class="top-nav">
            <div>
                <button class="btn btn-outline-primary d-lg-none" id="sidebarToggle">
                    <i class="fas fa-bars"></i>
                </button>
                <h4 class="mb-0 d-inline ms-3">Hospital Dashboard</h4>
            </div>
            
            <div class="user-profile">
                <div class="user-avatar">
                    <% if (employee != null && employee.getFirstName() != null && !employee.getFirstName().isEmpty()) { 
                        out.print(employee.getFirstName().charAt(0));
                    } else {
                        out.print("A");
                    } %>
                </div>
                <div class="user-info">
                    <h6>Welcome, <%= employee != null ? employee.getFirstName() : "Administrator" %></h6>
                    <small>Hospital Administrator</small>
                </div>
                <div class="dropdown ms-3">
                    <button class="btn btn-light btn-sm dropdown-toggle" type="button" data-bs-toggle="dropdown">
                        <i class="fas fa-cog"></i>
                    </button>
                    <ul class="dropdown-menu">
                        <li><a class="dropdown-item" href="#"><i class="fas fa-user me-2"></i> My Profile</a></li>
                        <li><a class="dropdown-item" href="#"><i class="fas fa-bell me-2"></i> Notifications</a></li>
                        <li><hr class="dropdown-divider"></li>
                        <li><a class="dropdown-item" href="index.jsp"><i class="fas fa-sign-out-alt me-2"></i> Logout</a></li>
                    </ul>
                </div>
            </div>
        </nav>
        
        <!-- Notifications (Replaces your JS notifications) -->
        <c:if test="${not empty param['add']}">
            <div class="notification notification-success">
                <div><i class="fas fa-check-circle me-2"></i> <strong>Success!</strong> New drug has been added to the pharmacy inventory.</div>
                <button type="button" class="btn-close" onclick="this.parentElement.style.display='none'"></button>
            </div>
        </c:if>
        <c:if test="${not empty param['delete']}">
            <div class="notification notification-success">
                <div><i class="fas fa-trash-alt me-2"></i> <strong>Success!</strong> Drug has been removed from the system.</div>
                <button type="button" class="btn-close" onclick="this.parentElement.style.display='none'"></button>
            </div>
        </c:if>
        <c:if test="${not empty param['update']}">
            <div class="notification notification-success">
                <div><i class="fas fa-sync-alt me-2"></i> <strong>Success!</strong> Drug information has been updated.</div>
                <button type="button" class="btn-close" onclick="this.parentElement.style.display='none'"></button>
            </div>
        </c:if>
        <c:if test="${not empty param['error']}">
            <div class="notification notification-error">
                <div><i class="fas fa-exclamation-triangle me-2"></i> <strong>Error!</strong> Operation could not be completed. Please try again.</div>
                <button type="button" class="btn-close" onclick="this.parentElement.style.display='none'"></button>
            </div>
        </c:if>
        
        <!-- Stats Cards -->
        <div class="row">
            <div class="col-md-3">
                <div class="stats-card patients">
                    <div class="stats-icon">
                        <i class="fas fa-user-injured"></i>
                    </div>
                    <div class="stats-value">1,248</div>
                    <div class="stats-label">Total Patients</div>
                    <div class="stats-change positive">
                        <i class="fas fa-arrow-up me-1"></i> 12% from last month
                    </div>
                </div>
            </div>
            <div class="col-md-3">
                <div class="stats-card doctors">
                    <div class="stats-icon">
                        <i class="fas fa-user-md"></i>
                    </div>
                    <div class="stats-value">68</div>
                    <div class="stats-label">Active Doctors</div>
                    <div class="stats-change positive">
                        <i class="fas fa-arrow-up me-1"></i> 3 new this month
                    </div>
                </div>
            </div>
            <div class="col-md-3">
                <div class="stats-card appointments">
                    <div class="stats-icon">
                        <i class="fas fa-calendar-check"></i>
                    </div>
                    <div class="stats-value">342</div>
                    <div class="stats-label">Today's Appointments</div>
                    <div class="stats-change negative">
                        <i class="fas fa-arrow-down me-1"></i> 8% from yesterday
                    </div>
                </div>
            </div>
            <div class="col-md-3">
                <div class="stats-card revenue">
                    <div class="stats-icon">
                        <i class="fas fa-dollar-sign"></i>
                    </div>
                    <div class="stats-value">₹842,560</div>
                    <div class="stats-label">Monthly Revenue</div>
                    <div class="stats-change positive">
                        <i class="fas fa-arrow-up me-1"></i> 18% from last month
                    </div>
                </div>
            </div>
        </div>
        
        <!-- Charts and Activity Row -->
        <div class="row">
            <div class="col-lg-8">
                <div class="chart-container">
                    <h5 class="chart-title">Patient Admissions Trend (Last 30 Days)</h5>
                    <canvas id="admissionsChart"></canvas>
                </div>
            </div>
            <div class="col-lg-4">
                <div class="activity-card">
                    <h5 class="chart-title">Recent Activity</h5>
                    <div class="activity-list">
                        <div class="activity-item">
                            <div class="activity-icon admission">
                                <i class="fas fa-procedures"></i>
                            </div>
                            <div class="activity-details">
                                <h6>New patient admission</h6>
                                <small>Rajesh Kumar • 10:30 AM</small>
                            </div>
                        </div>
                        <div class="activity-item">
                            <div class="activity-icon appointment">
                                <i class="fas fa-calendar-plus"></i>
                            </div>
                            <div class="activity-details">
                                <h6>Appointment scheduled</h6>
                                <small>Dr. Sharma • Cardiology • 9:45 AM</small>
                            </div>
                        </div>
                        <div class="activity-item">
                            <div class="activity-icon lab">
                                <i class="fas fa-flask"></i>
                            </div>
                            <div class="activity-details">
                                <h6>Lab results updated</h6>
                                <small>Patient ID: P-7823 • 9:15 AM</small>
                            </div>
                        </div>
                        <div class="activity-item">
                            <div class="activity-icon pharmacy">
                                <i class="fas fa-pills"></i>
                            </div>
                            <div class="activity-details">
                                <h6>Pharmacy order fulfilled</h6>
                                <small>Order #PH-5672 • 8:30 AM</small>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
        
        <!-- Quick Actions and Pharmacy Management -->
        <div class="row mt-4">
            <div class="col-lg-4">
                <div class="quick-actions-card">
                    <h5 class="chart-title">Quick Actions</h5>
                    <div class="row">
                        <div class="col-6">
                            <a href="#" class="quick-action-btn">
                                <i class="fas fa-user-plus quick-action-icon"></i>
                                <span>Add Patient</span>
                            </a>
                        </div>
                        <div class="col-6">
                            <a href="#" class="quick-action-btn">
                                <i class="fas fa-calendar-plus quick-action-icon"></i>
                                <span>Schedule</span>
                            </a>
                        </div>
                        <div class="col-6">
                            <a href="#" class="quick-action-btn">
                                <i class="fas fa-file-prescription quick-action-icon"></i>
                                <span>New Prescription</span>
                            </a>
                        </div>
                        <div class="col-6">
                            <a href="#" class="quick-action-btn">
                                <i class="fas fa-chart-line quick-action-icon"></i>
                                <span>Generate Report</span>
                            </a>
                        </div>
                    </div>
                    
                    <!-- Pharmacy Management Section (Replaces your includes) -->
                    <div class="mt-4 pt-3 border-top">
                        <h6 class="mb-3">Pharmacy Management</h6>
                        
                        <c:choose>
                            <c:when test="${ not empty param['uempid'] }">
                                <!-- Update Drug Form -->
                                <div class="card border">
                                    <div class="card-header bg-light">
                                        <h6 class="mb-0"><i class="fas fa-edit me-2"></i>Update Drug Information</h6>
                                    </div>
                                    <div class="card-body">
                                        <form>
                                            <div class="mb-3">
                                                <label class="form-label">Drug Name</label>
                                                <input type="text" class="form-control" value="Paracetamol 500mg" required>
                                            </div>
                                            <div class="mb-3">
                                                <label class="form-label">Manufacturer</label>
                                                <input type="text" class="form-control" value="MediPharma Ltd." required>
                                            </div>
                                            <div class="row">
                                                <div class="col-md-6 mb-3">
                                                    <label class="form-label">Current Stock</label>
                                                    <input type="number" class="form-control" value="245" required>
                                                </div>
                                                <div class="col-md-6 mb-3">
                                                    <label class="form-label">Reorder Level</label>
                                                    <input type="number" class="form-control" value="50" required>
                                                </div>
                                            </div>
                                            <div class="d-flex justify-content-between">
                                                <button type="submit" class="btn btn-primary">Update Drug</button>
                                                <a href="home.jsp" class="btn btn-outline-secondary">Cancel</a>
                                            </div>
                                        </form>
                                    </div>
                                </div>
                            </c:when>
                            <c:otherwise>
                                <!-- Add Drug Form -->
                                <div class="card border">
                                    <div class="card-header bg-light">
                                        <h6 class="mb-0"><i class="fas fa-plus-circle me-2"></i>Add New Drug to Inventory</h6>
                                    </div>
                                    <div class="card-body">
                                        <form>
                                            <div class="mb-3">
                                                <label class="form-label">Drug Name</label>
                                                <input type="text" class="form-control" placeholder="Enter drug name" required>
                                            </div>
                                            <div class="mb-3">
                                                <label class="form-label">Category</label>
                                                <select class="form-select">
                                                    <option>Analgesic</option>
                                                    <option>Antibiotic</option>
                                                    <option>Antihistamine</option>
                                                    <option>Cardiac</option>
                                                    <option>Other</option>
                                                </select>
                                            </div>
                                            <div class="row">
                                                <div class="col-md-6 mb-3">
                                                    <label class="form-label">Initial Stock</label>
                                                    <input type="number" class="form-control" placeholder="Quantity" required>
                                                </div>
                                                <div class="col-md-6 mb-3">
                                                    <label class="form-label">Unit Price (₹)</label>
                                                    <input type="number" step="0.01" class="form-control" placeholder="0.00" required>
                                                </div>
                                            </div>
                                            <button type="submit" class="btn btn-success w-100">Add to Pharmacy</button>
                                        </form>
                                    </div>
                                </div>
                            </c:otherwise>
                        </c:choose>
                    </div>
                </div>
            </div>
            
            <div class="col-lg-8">
                <div class="data-table">
                    <div class="table-header">
                        <h5 class="mb-0"><i class="fas fa-table me-2"></i>Today's Appointments</h5>
                    </div>
                    <div class="table-responsive">
                        <table class="table table-hover mb-0">
                            <thead class="table-light">
                                <tr>
                                    <th>Time</th>
                                    <th>Patient</th>
                                    <th>Doctor</th>
                                    <th>Department</th>
                                    <th>Status</th>
                                    <th>Action</th>
                                </tr>
                            </thead>
                            <tbody>
                                <tr>
                                    <td>09:00 AM</td>
                                    <td>Priya Sharma</td>
                                    <td>Dr. R. Gupta</td>
                                    <td>Cardiology</td>
                                    <td><span class="badge bg-success">Confirmed</span></td>
                                    <td><button class="btn btn-sm btn-outline-primary">View</button></td>
                                </tr>
                                <tr>
                                    <td>10:30 AM</td>
                                    <td>Arun Patel</td>
                                    <td>Dr. S. Mishra</td>
                                    <td>Orthopedics</td>
                                    <td><span class="badge bg-warning">Waiting</span></td>
                                    <td><button class="btn btn-sm btn-outline-primary">View</button></td>
                                </tr>
                                <tr>
                                    <td>11:15 AM</td>
                                    <td>Meena Reddy</td>
                                    <td>Dr. A. Joshi</td>
                                    <td>Pediatrics</td>
                                    <td><span class="badge bg-success">Confirmed</span></td>
                                    <td><button class="btn btn-sm btn-outline-primary">View</button></td>
                                </tr>
                                <tr>
                                    <td>02:00 PM</td>
                                    <td>Rohit Verma</td>
                                    <td>Dr. K. Singh</td>
                                    <td>Neurology</td>
                                    <td><span class="badge bg-secondary">Scheduled</span></td>
                                    <td><button class="btn btn-sm btn-outline-primary">View</button></td>
                                </tr>
                                <tr>
                                    <td>03:45 PM</td>
                                    <td>Anjali Desai</td>
                                    <td>Dr. P. Choudhary</td>
                                    <td>Dermatology</td>
                                    <td><span class="badge bg-danger">Cancelled</span></td>
                                    <td><button class="btn btn-sm btn-outline-secondary">Reschedule</button></td>
                                </tr>
                            </tbody>
                        </table>
                    </div>
                </div>
                
                <!-- System Status -->
                <div class="row mt-4">
                    <div class="col-md-6">
                        <div class="chart-container">
                            <h5 class="chart-title">Department Load</h5>
                            <canvas id="departmentChart" height="200"></canvas>
                        </div>
                    </div>
                    <div class="col-md-6">
                        <div class="chart-container">
                            <h5 class="chart-title">System Status</h5>
                            <div class="mt-3">
                                <div class="d-flex justify-content-between mb-2">
                                    <span>Server Uptime</span>
                                    <span class="text-success">99.8%</span>
                                </div>
                                <div class="progress mb-3" style="height: 8px;">
                                    <div class="progress-bar bg-success" style="width: 99.8%"></div>
                                </div>
                                
                                <div class="d-flex justify-content-between mb-2">
                                    <span>Database Health</span>
                                    <span class="text-success">Optimal</span>
                                </div>
                                <div class="progress mb-3" style="height: 8px;">
                                    <div class="progress-bar bg-success" style="width: 100%"></div>
                                </div>
                                
                                <div class="d-flex justify-content-between mb-2">
                                    <span>Storage Usage</span>
                                    <span class="text-warning">78%</span>
                                </div>
                                <div class="progress mb-3" style="height: 8px;">
                                    <div class="progress-bar bg-warning" style="width: 78%"></div>
                                </div>
                                
                                <div class="alert alert-info mt-3">
                                    <i class="fas fa-info-circle me-2"></i>
                                    <small>Next system backup scheduled: Today, 11:00 PM</small>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
        
        <!-- Footer -->
        <footer class="mt-5 pt-4 border-top">
            <div class="row">
                <div class="col-md-6">
                    <p class="text-muted small">&copy; 2025 MediCare Hub Hospital Management System. All rights reserved.</p>
                </div>
                <div class="col-md-6 text-md-end">
                    <p class="text-muted small">Data last refreshed: <span id="currentTime"></span></p>
                </div>
            </div>
        </footer>
    </div>

    <!-- Bootstrap JS -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0-alpha1/dist/js/bootstrap.bundle.min.js"></script>
    
    <!-- Custom JS -->
    <script>
        // Sidebar toggle for mobile
        document.getElementById('sidebarToggle').addEventListener('click', function() {
            document.getElementById('sidebar').classList.toggle('show');
        });
        
        // Update current time
        function updateTime() {
            const now = new Date();
            const timeString = now.toLocaleTimeString([], {hour: '2-digit', minute:'2-digit'});
            const dateString = now.toLocaleDateString();
            document.getElementById('currentTime').textContent = dateString + ' ' + timeString;
        }
        updateTime();
        setInterval(updateTime, 60000); // Update every minute
        
        // Chart.js Implementation
        document.addEventListener('DOMContentLoaded', function() {
            // Admissions Trend Chart
            const admissionsCtx = document.getElementById('admissionsChart').getContext('2d');
            new Chart(admissionsCtx, {
                type: 'line',
                data: {
                    labels: ['Day 1', 'Day 5', 'Day 10', 'Day 15', 'Day 20', 'Day 25', 'Day 30'],
                    datasets: [{
                        label: 'Patient Admissions',
                        data: [42, 48, 55, 51, 60, 58, 65],
                        borderColor: '#0d6efd',
                        backgroundColor: 'rgba(13, 110, 253, 0.1)',
                        borderWidth: 2,
                        fill: true,
                        tension: 0.4
                    }]
                },
                options: {
                    responsive: true,
                    plugins: {
                        legend: {
                            display: false
                        }
                    },
                    scales: {
                        y: {
                            beginAtZero: true,
                            title: {
                                display: true,
                                text: 'Number of Patients'
                            }
                        }
                    }
                }
            });
            
            // Department Load Chart
            const departmentCtx = document.getElementById('departmentChart').getContext('2d');
            new Chart(departmentCtx, {
                type: 'doughnut',
                data: {
                    labels: ['Cardiology', 'Orthopedics', 'Pediatrics', 'Neurology', 'Dermatology'],
                    datasets: [{
                        data: [28, 22, 19, 16, 15],
                        backgroundColor: [
                            '#0d6efd',
                            '#20c997',
                            '#fd7e14',
                            '#6f42c1',
                            '#dc3545'
                        ],
                        borderWidth: 1
                    }]
                },
                options: {
                    responsive: true,
                    plugins: {
                        legend: {
                            position: 'bottom'
                        }
                    }
                }
            });
        });
    </script>
</body>
</html>