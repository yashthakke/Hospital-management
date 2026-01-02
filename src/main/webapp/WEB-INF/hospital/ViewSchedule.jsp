<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8"/>
  <title>Doctor Schedule — Calm Clinic Theme</title>
  <!-- Bootstrap CSS -->
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet"/>
  <!-- FullCalendar CSS -->
  <link href="https://cdn.jsdelivr.net/npm/fullcalendar@6.1.15/index.global.min.css" rel="stylesheet"/>
  <style>
    body {
      background-color: #f4f9f9;
      color: #2c3e50;
      font-family: "Segoe UI", Tahoma, sans-serif;
    }

    #calendar {
      max-width: 900px;
      margin: 40px auto;
      background: #ffffff;
      border-radius: 8px;
      box-shadow: 0 4px 12px rgba(0,0,0,0.05);
      padding: 12px;
    }

    .btn-toggle-list {
      margin-bottom: 20px;
    }

    .schedule-list .card {
      border: none;
      border-radius: 8px;
      box-shadow: 0 2px 8px rgba(0,0,0,0.06);
      margin-bottom: 16px;
      transition: transform 0.2s;
    }

    .schedule-list .card:hover {
      transform: translateY(-3px);
    }

    /* Available slots cyan */
    .card-available {
      background: #00bcd4; 
      color: #fff;
    }

    /* Past/unavailable slots gray */
    .card-booked {
      background: #d3d3d3;
      color: #333;
    }

    .badge-status {
      font-size: 0.85rem;
    }

    /* FullCalendar event styling */
    .fc .fc-event.available {
      background-color: #00bcd4 !important; /* cyan */
      color: white !important;
    }

    .fc .fc-event.booked {
      background-color: #d3d3d3 !important; /* gray */
      color: #333 !important;
    }

    /* Past day cells */
    .fc-day.past-day {
      background-color: #f0f0f0 !important;
      color: #999 !important;
    }

    /* Today events pulse */
    .fc-event.today-event {
      border: 2px solid #00acc1 !important;
      box-shadow: 0 0 8px #00e5ff;
      background-color: #00bcd4 !important; 
      color: #fff !important;
      font-weight: 600;
      animation: pulseEvent 2s infinite;
    }

    /* Keyframes for event pulsing */
    @keyframes pulseEvent {
      0% {
        box-shadow: 0 0 8px #00e5ff, 0 0 0px #00e5ff;
        transform: scale(1);
      }
      50% {
        box-shadow: 0 0 16px #00e5ff, 0 0 4px #00e5ff;
        transform: scale(1.02);
      }
      100% {
        box-shadow: 0 0 8px #00e5ff, 0 0 0px #00e5ff;
        transform: scale(1);
      }
    }

    .fc .fc-button {
      border: none;
    }

    .fc .fc-toolbar-title {
      color: #2c3e50;
    }
  </style>
</head>
<body>

<div class="container my-4">
  <h2 class="text-center mb-4">📅 My Schedule</h2>

  <!-- Button to toggle list view -->
  <div class="text-center">
    <button id="toggleListBtn" class="btn btn-outline-primary btn-toggle-list">
      Show Schedule List
    </button>
  </div>

  <!-- Calendar -->
  <div id="calendar"></div>

  <!-- Schedule list -->
  <div id="scheduleList" class="schedule-list mt-5" style="display: none;">
    <c:forEach var="s" items="${schedules}">
      <div class="card ${s.availableStatus ? 'card-available' : 'card-booked'}">
        <div class="card-body">
          <h5 class="card-title mb-2">
            ${s.scheduleDate} <small class="text-muted">(${s.scheduleDate.dayOfWeek})</small>
          </h5>
          <p class="mb-1"><strong>Time:</strong> ${s.startTime} - ${s.endTime}</p>
          <p class="mb-1"><strong>Max Patients:</strong> ${s.maxPatients}</p>
          <c:choose>
            <c:when test="${s.availableStatus}">
              <span class="badge bg-info badge-status">Available</span>
            </c:when>
            <c:otherwise>
              <span class="badge bg-secondary badge-status">Not Available</span>
            </c:otherwise>
          </c:choose>
        </div>
      </div>
    </c:forEach>

    <c:if test="${empty schedules}">
      <p class="text-muted">No schedule entries found.</p>
    </c:if>
  </div>

</div>

<!-- FullCalendar JS -->
<script src="https://cdn.jsdelivr.net/npm/fullcalendar@6.1.15/index.global.min.js"></script>
<script>
document.addEventListener('DOMContentLoaded', function() {
  var calendarEl = document.getElementById('calendar');
  var today = new Date();
  today.setHours(0,0,0,0);

  var events = [
    <c:forEach var="s" items="${schedules}" varStatus="loop">
      {
        title: 'Slot: ${s.startTime} - ${s.endTime}',
        start: '${s.scheduleDate}T${s.startTime}',
        end:   '${s.scheduleDate}T${s.endTime}',
        classNames: ['${s.availableStatus ? "available" : "booked"}']
      }<c:if test="${!loop.last}">,</c:if>
    </c:forEach>
  ];

  var calendar = new FullCalendar.Calendar(calendarEl, {
    themeSystem: 'bootstrap5',
    initialView: 'dayGridMonth',
    headerToolbar: {
      left: 'prev,next today',
      center: 'title',
      right: 'dayGridMonth,timeGridWeek,timeGridDay'
    },
    events: events,
    eventDisplay: 'block',
    displayEventTime: true,
    eventTimeFormat: {
      hour: 'numeric',
      minute: '2-digit',
      hour12: true
    },
    eventDidMount: function(info) {
      var eventStart = new Date(info.event.start);
      eventStart.setHours(0,0,0,0);
      var eventEnd = new Date(info.event.end);
      eventEnd.setHours(0,0,0,0);

      // Past events gray
      if(eventEnd < today) {
        info.el.classList.remove('available');
        info.el.classList.add('booked');
      }

      // Today events glowing and pulsing
      if(eventStart.getTime() === today.getTime()) {
        info.el.classList.add('today-event');
      }
    },
    dayCellClassNames: function(arg) {
      var date = arg.date;
      date.setHours(0,0,0,0);
      if(date < today) return ['past-day'];
      return []; // No border or animation for today cell
    }
  });

  calendar.render();

  // Toggle list view
  var btn = document.getElementById('toggleListBtn');
  var listDiv = document.getElementById('scheduleList');
  btn.addEventListener('click', function() {
    if(listDiv.style.display === 'none' || listDiv.style.display === '') {
      listDiv.style.display = 'block';
      btn.textContent = 'Hide Schedule List';
    } else {
      listDiv.style.display = 'none';
      btn.textContent = 'Show Schedule List';
    }
  });
});
</script>
</body>
</html>
