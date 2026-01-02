<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Staff Dashboard</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">
    <style>
        body {
            font-family: 'Poppins', sans-serif;
            background: linear-gradient(to right, #eef2f7, #dfe6ed);
            color: #333;
        }
        .dashboard-container {
            max-width: 1300px;
            margin: 50px auto;
            padding: 0 15px;
        }

        /* Cards */
        .card {
            border: none;
            border-radius: 20px;
            box-shadow: 0 12px 25px rgba(0,0,0,0.08);
            transition: transform 0.3s ease, box-shadow 0.3s ease;
        }
        .card:hover {
            transform: translateY(-5px);
            box-shadow: 0 20px 35px rgba(0,0,0,0.12);
        }
        .card-header {
            background: linear-gradient(135deg, #6a11cb, #2575fc);
            color: white;
            font-weight: 600;
            font-size: 1.3rem;
            border-top-left-radius: 20px;
            border-top-right-radius: 20px;
            display: flex;
            align-items: center;
            gap: 10px;
        }

        /* Summary widgets */
        .summary-card {
            text-align: center;
            padding: 20px;
            border-radius: 15px;
            color: white;
            box-shadow: 0 10px 20px rgba(0,0,0,0.08);
            transition: transform 0.3s ease;
        }
        .summary-card:hover { transform: translateY(-3px); }
        .summary-pending { background: #ffc107; }
        .summary-approved { background: #28a745; }
        .summary-rejected { background: #dc3545; }
        .summary-card i { font-size: 2rem; margin-bottom: 10px; }

        /* Progress bars */
        .progress {
            height: 25px;
            border-radius: 15px;
            overflow: hidden;
            margin-bottom: 20px;
        }
        .progress-bar { display: flex; align-items: center; justify-content: center; font-weight: 600; }

        /* Table */
        .table {
            border-radius: 15px;
            overflow: hidden;
            box-shadow: 0 10px 20px rgba(0,0,0,0.05);
        }
        .table th, .table td { vertical-align: middle !important; font-size: 0.95rem; }
        .table-hover tbody tr:hover { background-color: #e0f7fa !important; transition: background-color 0.3s ease; }

        /* Badge statuses */
        .badge-status { font-size: 0.85rem; padding: 0.45em 0.8em; border-radius: 15px; display: inline-flex; align-items: center; gap: 5px; font-weight: 500; }
        .status-pending { background: linear-gradient(120deg, #fff3cd, #ffe8a1); color: #856404; }
        .status-approved { background: linear-gradient(120deg, #d4edda, #a8e6cf); color: #155724; }
        .status-rejected { background: linear-gradient(120deg, #f8d7da, #f1a1a8); color: #721c24; }

        .no-data { text-align: center; color: #6c757d; padding: 60px 0; font-size: 1.2rem; }

        /* Tabs */
        .nav-tabs .nav-link.active { background-color: #6a11cb; color: #fff; border-radius: 10px; }
        .nav-tabs .nav-link { border-radius: 10px; }

        /* Buttons */
        .btn { font-size: 0.85rem; margin: 2px; }

        /* Responsive */
        @media (max-width: 768px) {
            .card-header { font-size: 1.2rem; }
            .badge-status { font-size: 0.75rem; }
        }
    </style>
</head>
<body>

<div class="container dashboard-container">

    <!-- Staff Info -->
    <div class="card mb-4">
        <div class="card-header"><i class="fas fa-user-circle"></i> Welcome, <c:out value="${staff.loginUser.username}"/></div>
        <div class="card-body">
            <p><i class="fas fa-envelope"></i> Email: <c:out value="${staff.loginUser.email}"/></p>
            <c:if test="${not empty staff.department}">
                <p><i class="fas fa-building"></i> Department: <c:out value="${staff.department.departmentName}"/></p>
            </c:if>
        </div>
    </div>

    <!-- Summary Widgets -->
    <div class="row mb-4">
        <c:set var="totalRequests" value="${fn:length(labRequests)}"/>
        <c:set var="pendingCount" value="0"/>
        <c:set var="approvedCount" value="0"/>
        <c:set var="rejectedCount" value="0"/>
        <c:forEach var="req" items="${labRequests}">
            <c:choose>
                <c:when test="${req.status == 'Pending'}">
                    <c:set var="pendingCount" value="${pendingCount+1}"/>
                </c:when>
                <c:when test="${req.status == 'Approved'}">
                    <c:set var="approvedCount" value="${approvedCount+1}"/>
                </c:when>
                <c:when test="${req.status == 'Rejected'}">
                    <c:set var="rejectedCount" value="${rejectedCount+1}"/>
                </c:when>
            </c:choose>
        </c:forEach>

        <div class="col-md-4 mb-3">
            <div class="summary-card summary-pending">
                <i class="fas fa-hourglass-half"></i>
                <h3><c:out value="${pendingCount}"/></h3>
                <p>Pending Requests</p>
            </div>
        </div>
        <div class="col-md-4 mb-3">
            <div class="summary-card summary-approved">
                <i class="fas fa-check-circle"></i>
                <h3><c:out value="${approvedCount}"/></h3>
                <p>Approved Requests</p>
            </div>
        </div>
        <div class="col-md-4 mb-3">
            <div class="summary-card summary-rejected">
                <i class="fas fa-times-circle"></i>
                <h3><c:out value="${rejectedCount}"/></h3>
                <p>Rejected Requests</p>
            </div>
        </div>
    </div>

    <!-- Status Progress Bar -->
    <div class="progress">
        <c:if test="${totalRequests > 0}">
            <div class="progress-bar bg-warning" role="progressbar" style="width: ${pendingCount*100/totalRequests}%"
                 title="Pending: ${pendingCount}">${pendingCount}</div>
            <div class="progress-bar bg-success" role="progressbar" style="width: ${approvedCount*100/totalRequests}%"
                 title="Approved: ${approvedCount}">${approvedCount}</div>
            <div class="progress-bar bg-danger" role="progressbar" style="width: ${rejectedCount*100/totalRequests}%"
                 title="Rejected: ${rejectedCount}">${rejectedCount}</div>
        </c:if>
        <c:if test="${totalRequests == 0}">
            <div class="progress-bar bg-secondary" style="width:100%">No Requests</div>
        </c:if>
    </div>

    <!-- Tabs for Pending / Approved / Rejected -->
    <ul class="nav nav-tabs mb-3" id="statusTabs" role="tablist">
        <li class="nav-item">
            <a class="nav-link active" id="pending-tab" data-bs-toggle="tab" href="#pending" role="tab">Pending</a>
        </li>
        <li class="nav-item">
            <a class="nav-link" id="approved-tab" data-bs-toggle="tab" href="#approved" role="tab">Approved</a>
        </li>
        <li class="nav-item">
            <a class="nav-link" id="rejected-tab" data-bs-toggle="tab" href="#rejected" role="tab">Rejected</a>
        </li>
    </ul>

    <div class="tab-content">
        <!-- Pending Requests -->
        <div class="tab-pane fade show active" id="pending" role="tabpanel">
            <c:if test="${pendingCount > 0}">
                <table class="table table-hover align-middle text-center">
                    <thead class="table-light">
                        <tr>
                            <th>#</th>
                            <th>Patient</th>
                            <th>Doctor</th>
                            <th>Tests</th>
                            <th>Status</th>
                            <th>Action</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:forEach var="request" items="${labRequests}" varStatus="loop">
                            <c:if test="${request.status == 'Pending'}">
                                <tr class="status-pending">
                                    <td><c:out value="${loop.index + 1}"/></td>
                                    <td><i class="fas fa-user-injured text-primary"></i> <c:out value="${request.patient.fullName}"/></td>
                                    <td><i class="fas fa-user-md text-success"></i> <c:out value="${request.doctor.fullName}"/></td>
                                    <td>
                                        <c:set var="testNames" value="" />
                                        <c:forEach var="id" items="${fn:split(request.testIds, ',')}">
                                            <c:forEach var="t" items="${tests}">
                                                <c:if test="${t.testId == id}">
                                                    <c:set var="testNames" value="${testNames}${t.name}, " />
                                                </c:if>
                                            </c:forEach>
                                        </c:forEach>
                                        <c:out value="${fn:substring(testNames, 0, testNames.length()-2)}"/>
                                    </td>
                                    <td>
                                        <span class="badge badge-status status-pending">
                                            <i class="fas fa-circle-notch"></i> <c:out value="${request.status}"/>
                                        </span>
                                    </td>
                                    <td>
                                        <a href="updateLabStatus?id=${request.labRequestId}&status=Approved" class="btn btn-success btn-sm"><i class="fas fa-check"></i> Approve</a>
                                        <a href="updateLabStatus?id=${request.labRequestId}&status=Rejected" class="btn btn-danger btn-sm"><i class="fas fa-times"></i> Reject</a>
                                    </td>
                                </tr>
                            </c:if>
                        </c:forEach>
                    </tbody>
                </table>
            </c:if>
            <c:if test="${pendingCount == 0}">
                <div class="no-data"><i class="fas fa-info-circle"></i> No pending requests.</div>
            </c:if>
        </div>

        <!-- Approved Requests -->
        <div class="tab-pane fade" id="approved" role="tabpanel">
            <c:if test="${approvedCount > 0}">
                <table class="table table-hover align-middle text-center">
                    <thead class="table-light">
                        <tr>
                            <th>#</th>
                            <th>Patient</th>
                            <th>Doctor</th>
                            <th>Tests</th>
                            <th>Status</th>
                            <th>Action</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:forEach var="request" items="${labRequests}" varStatus="loop">
                            <c:if test="${request.status == 'Approved'}">
                                <tr class="status-approved">
                                    <td><c:out value="${loop.index + 1}"/></td>
                                    <td><i class="fas fa-user-injured text-primary"></i> <c:out value="${request.patient.fullName}"/></td>
                                    <td><i class="fas fa-user-md text-success"></i> <c:out value="${request.doctor.fullName}"/></td>
                                    <td>
                                        <c:set var="testNames" value="" />
                                        <c:forEach var="id" items="${fn:split(request.testIds, ',')}">
                                            <c:forEach var="t" items="${tests}">
                                                <c:if test="${t.testId == id}">
                                                    <c:set var="testNames" value="${testNames}${t.name}, " />
                                                </c:if>
                                            </c:forEach>
                                        </c:forEach>
                                        <c:out value="${fn:substring(testNames, 0, testNames.length()-2)}"/>
                                    </td>
                                    <td>
                                        <span class="badge badge-status status-approved">
                                            <i class="fas fa-circle-notch"></i> <c:out value="${request.status}"/>
                                        </span>
                                    </td>
                                    <td>
                                        <a href="addTestResult?id=${request.labRequestId}" class="btn btn-primary btn-sm"><i class="fas fa-plus"></i> Add Details</a>
                                    </td>
                                </tr>
                            </c:if>
                        </c:forEach>
                    </tbody>
                </table>
            </c:if>
            <c:if test="${approvedCount == 0}">
                <div class="no-data"><i class="fas fa-info-circle"></i> No approved requests.</div>
            </c:if>
        </div>

        <!-- Rejected Requests -->
        <div class="tab-pane fade" id="rejected" role="tabpanel">
            <c:if test="${rejectedCount > 0}">
                <table class="table table-hover align-middle text-center">
                    <thead class="table-light">
                        <tr>
                            <th>#</th>
                            <th>Patient</th>
                            <th>Doctor</th>
                            <th>Tests</th>
                            <th>Status</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:forEach var="request" items="${labRequests}" varStatus="loop">
                            <c:if test="${request.status == 'Rejected'}">
                                <tr class="status-rejected">
                                    <td><c:out value="${loop.index + 1}"/></td>
                                    <td><i class="fas fa-user-injured text-primary"></i> <c:out value="${request.patient.fullName}"/></td>
                                    <td><i class="fas fa-user-md text-success"></i> <c:out value="${request.doctor.fullName}"/></td>
                                    <td>
                                        <c:set var="testNames" value="" />
                                        <c:forEach var="id" items="${fn:split(request.testIds, ',')}">
                                            <c:forEach var="t" items="${tests}">
                                                <c:if test="${t.testId == id}">
                                                    <c:set var="testNames" value="${testNames}${t.name}, " />
                                                </c:if>
                                            </c:forEach>
                                        </c:forEach>
                                        <c:out value="${fn:substring(testNames, 0, testNames.length()-2)}"/>
                                    </td>
                                    <td>
                                        <span class="badge badge-status status-rejected">
                                            <i class="fas fa-circle-notch"></i> <c:out value="${request.status}"/>
                                        </span>
                                    </td>
                                </tr>
                            </c:if>
                        </c:forEach>
                    </tbody>
                </table>
            </c:if>
            <c:if test="${rejectedCount == 0}">
                <div class="no-data"><i class="fas fa-info-circle"></i> No rejected requests.</div>
            </c:if>
        </div>
    </div>

</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
<script src="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/js/all.min.js"></script>
</body>
</html>
