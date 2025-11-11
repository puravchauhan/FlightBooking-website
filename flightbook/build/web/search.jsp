<%@ page import="java.util.List" %>
<%@ page import="flightbook.Flight" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Available Flights</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <!-- Swiper CSS -->
  <link href="https://cdn.jsdelivr.net/npm/swiper@11/swiper-bundle.min.css" rel="stylesheet"/>
    <style>
        body {
            background-color: #f8f9fa;
        }
        .flight-card {
      background: #fff;
      border: 1px solid #eee;
      border-radius: 12px;
      padding: 20px;
      display: flex;
      align-items: center;
      justify-content: space-between;
      flex-wrap: wrap;
       transition: transform 0.2s ease, box-shadow 0.2s ease;
      box-shadow: 0 2px 6px rgba(0,0,0,0.05);
      margin-bottom: 20px;
    }
    .flight-card:hover{
         transform: translateY(-3px);
            box-shadow: 0 4px 10px rgba(0,0,0,0.15);
    }

    .flight-logo {
      width: 50px;
      height: 50px;
      border-radius: 50%;
      object-fit: contain;
      margin-right: 10px;
     margin-bottom: 10px
    }

    .flight-info {
      display: flex;
      align-items: center;
      gap: 10px;
    }

    .flight-name {
      font-weight: 600;
      font-size: 15px;
    }

    .flight-code {
      color: #666;
      font-size: 13px;
    }

    .flight-time {
      text-align: center;
    }

    .flight-time h5 {
      font-weight: 700;
      margin-bottom: 3px;
    }

    .flight-time small {
      color: #777;
    }

    .price {
      font-size: 20px;
      font-weight: 700;
      color: #000;
    }

    .offer-text {
      color: #0d9b4d;
      font-weight: 600;
      font-size: 14px;
    }

    .book-btn {
      background: #4F8BA8;
      color: white;
      border: none;
      padding: 8px 25px;
      border-radius: 8px;
      font-weight: 600;
      width: 600px;
    }

    .lock-btn {
      background: #fff5ef;
      color: black;
      border: none;
      border-radius: 8px;
      padding: 6px 15px;
      font-weight: 500;
      font-size: 14px;
    }

    .lock-btn i {
      color: #ff6600;
      margin-right: 5px;
    }

    .details-link {
      color: #ff6600;
      font-weight: 500;
      font-size: 14px;
      text-decoration: none;
    }

    .details-link:hover {
      text-decoration: underline;
    }

    @media (max-width: 768px) {
      .flight-card {
        flex-direction: column;
        align-items: flex-start;
      }
      .book-btn {
        width: 100%;
        margin-top: 10px;
      }
      .lock-btn {
        width: 100%;
        margin-top: 8px;
      }
    }
        
        
        .price-slider {
      background: #fff;
      border-radius: 12px;
      padding: 10px;
      box-shadow: 0 3px 8px rgba(0, 0, 0, 0.08);
    
      margin: 40px auto;
    }

    .swiper {
      width: 100%;
      padding: 10px 0;
    }

    .swiper-slide {
      background: #fff;
      border: 1px solid #ddd;
      border-radius: 10px;
      text-align: center;
      padding: 12px 10px;
      transition: 0.3s;
      cursor: pointer;
    }

    .swiper-slide:hover {
      border-color: black;
    }

    .swiper-slide.active {
      border: 2px solid #4F8BA8;
      color: #11161B;
      font-weight: 600;
    }

    .swiper-slide small {
      display: block;
      font-size: 13px;
      color: #666;
    }

    .swiper-slide strong {
      display: block;
      margin-top: 4px;
      font-size: 15px;
    }

    .swiper-button-next,
    .swiper-button-prev {
      background: #fff;
      border: 1px solid #ddd;
      width: 35px;
      height: 35px;
      border-radius: 50%;
      color: #333;
      transition: 0.3s;
    }

    .swiper-button-next:hover,
    .swiper-button-prev:hover {
      background: #007bff;
      color: #fff;
    }

    .swiper-button-next::after,
    .swiper-button-prev::after {
      font-size: 16px;
      font-weight: bold;
    }
    
    
    .flight-logo {
      width: 40px;
      height: auto;
    }

    .layover {
      text-align: center;
      background: #f8f8f8;
      border-radius: 50px;
      font-size: 14px;
      padding: 8px 20px;
      color: #d97706;
      font-weight: 500;
      display: inline-block;
    }

    .divider-line {
      height: 1px;
      background: #ddd;
      margin: 20px 0;
    }

    .price-section {
      position: sticky;
      bottom: 0;
      background: #fff;
      border-top: 1px solid #ddd;
      padding: 15px 20px;
      display: flex;
      justify-content: space-between;
      align-items: center;
      flex-wrap: wrap;
      gap: 10px;
    }

    .btn-orange {
      background-color: #ff6b00;
      color: white;
      border-radius: 8px;
      padding: 10px 25px;
      border: none;
      
    }

    .btn-orange:hover {
      background-color: #e55d00;
      color: white;
    }

    .lock-btn {
      background-color: #fff4ec;
      color: #ff6b00;
      border-radius: 8px;
      border: 1px solid #ffd8b3;
      padding: 10px 20px;
    }

    .lock-btn i {
      color: #ff6b00;
      margin-right: 5px;
    }

.offcanvas-end {
  width: 655px !important; /* Default desktop width */
  max-width: 100%;
}

    @media (max-width: 576px) {
      .offcanvas-end {
        width: 100% !important;
      }
      .flight-time {
        font-size: 18px;
      }
    }
    
    .flight-card1 {
        padding: 20px;
           margin-bottom: 20px;
    }

    .airline-logo {
      width: 40px;
      height: 40px;
      object-fit: contain;
    }

    .divider-line {
      border-top: 1px solid #ddd;
      margin: 20px 0;
      position: relative;
    }

    .layover-text {
      background: #fff;
      padding: 5px 15px;
      border: 1px solid #ddd;
      border-radius: 50px;
      display: inline-block;
      position: relative;
      top: -16px;
      color: #c77f07;
      font-weight: 500;
      font-size: 14px;
    }

    .time {
      font-size: 24px;
      font-weight: 600;
    }

    .airport-code {
      font-weight: 600;
    }

    .airport-name {
      font-size: 14px;
      color: #555;
    }

    .duration {
      font-size: 14px;
      color: #666;
      text-align: center;
    }

    .baggage i {
      font-size: 16px;
      margin-right: 5px;
    }

    @media (max-width: 768px) {
      .flight-info {
        text-align: center;
      }
      .divider-line {
        margin: 30px 0 15px 0;
      }
    }
    a{
         text-decoration: none;
    }
    </style>
</head>
<body>

    
 <div class="container-fluid mt-4">
 

  <%
    List<Flight> flights = (List<Flight>) request.getAttribute("flights");
    if (flights != null && !flights.isEmpty()) {
        for (Flight f : flights) {
  %>

  <div class="container-fluid mb-3">
    <div class="flight-card d-flex flex-wrap align-items-center justify-content-between p-3">

      <!-- Airline Info -->
      <div class="d-flex align-items-center col-md-2 mb-2 mb-md-0">
<img src="uploads/air-india.png"
     alt="Flight Image"
     width="55" height="55"
     style="border-radius:10px;">



    


        <div>
          <div class="flight-name fw-bold"><%= f.getFlightName() %></div>
          <div class="flight-code">IX1176</div> <!-- Use your flight code or ID -->
        </div>
      </div>

      <!-- Departure -->
      <div class="flight-time col-md-2 text-center">
        <h5 class="mb-0"><%= f.getStartTime() %></h5>
        <small><%= f.getSource() %></small>
      </div>

      <!-- Duration -->
      <div class="text-center col-md-2">
        <div><%= f.getDuration() %></div>
        <small>Non-stop</small>
      </div>

      <!-- Arrival -->
      <div class="flight-time col-md-2 text-center">
        <h5 class="mb-0"><%= f.getReachTime() %></h5>
        <small class="text-danger"><%= f.getDestination() %></small>
      </div>

      <!-- Price -->
      <div class="text-center col-md-2 mt-2 mt-md-0">
        <div class="price"><i class="bi bi-currency-rupee me-1"></i><%= f.getPrice() %></div>
        <div class="offer-text text-success">Extra <i class="bi bi-currency-rupee me-1"></i>345 Off</div>
      </div>

      <!-- Buttons -->
      <div class="text-end col-md-2 mt-3 mt-md-0">
          <a href="flightBooking.jsp?flightName=<%=f.getFlightName()%>&source=<%=f.getSource()%>&destination=<%=f.getDestination()%>&date=<%=f.getDate()%>&price=<%=f.getPrice()%>&startTime=<%=f.getStartTime()%>&reachTime=<%=f.getReachTime()%>&duration=<%=f.getDuration()%>"
         class="book-btn">Book Now</a>
        
        <a href="#" class="details-link d-block mt-2 text-decoration-none text-primary"  data-bs-toggle="offcanvas" data-bs-target="#flightDetails">Flight Details ></a>
      </div>
    </div>
  </div>
        
        
  <!-- Flight Details Offcanvas -->
  <div class="offcanvas offcanvas-end" tabindex="-1" id="flightDetails" aria-labelledby="flightDetailsLabel">
    <div class="offcanvas-header border-bottom">
      <ul class="nav nav-tabs border-0">
        <li class="nav-item"><a class="nav-link active" href="#">Flight Details</a></li>
        <li class="nav-item"><a class="nav-link text-muted" href="#">Cancellation</a></li>
        <li class="nav-item"><a class="nav-link text-muted" href="#">Rescheduling</a></li>
      </ul>
      <button type="button" class="btn-close" data-bs-dismiss="offcanvas"></button>
    </div>

    <div class="offcanvas-body">
        <div class="d-flex gap-2">
      <h5 class="fw-semibold"><%= f.getSource() %></h5> <i class="bi bi-arrow-right mx-2"></i>
       <h5 class="fw-semibold"><%= f.getDestination() %></h5>
      </div>
      <p class="text-muted small mb-4">Fri, 3 Nov <i class="bi bi-dot"></i> 2 stops <i class="bi bi-dot"></i> <%= f.getDuration() %> <i class="bi bi-dot"></i> Economy</p>

      <!-- Flight 1 -->
        <div class="flight-card1">
    <div class="d-flex align-items-center mb-3">
      <img src="https://images.ixigo.com/img/common-resources/airline-new/IX.png" class="airline-logo me-2" alt="IndiGo">
      <h6 class="mb-0">IndiGo <span class="text-secondary">| 6E 541</span></h6>
    </div>

    <div class="row align-items-center">
      <div class="col-md-3 text-md-start text-center mb-3 mb-md-0">
        <p class="mb-0 text-secondary small">Fri, 31 Oct</p>
        <div class="time"><%= f.getStartTime() %></div>
        <div class="airport-code"><%= f.getSource() %></div>
        <div class="airport-name">Delhi Indira Gandhi International Airport</div>
        <div class="text-secondary small">Terminal 1</div>
      </div>

      <div class="col-md-3 text-center duration">
        <div><%= f.getDuration() %></div>
        <div><i class="bi bi-arrow-right"></i></div>
      </div>

      <div class="col-md-3 text-md-start text-center mb-3 mb-md-0">
        <p class="mb-0 text-secondary small">Fri, 2 Nov</p>
        <div class="time"><%= f.getReachTime() %></div>
        <div class="airport-code"><%= f.getDestination() %></div>
        <div class="airport-name">Manohar International Airport</div>
        <div class="text-secondary small">--</div>
      </div>

      <div class="col-md-3 text-md-start text-center baggage">
        <p class="mb-1 fw-bold">Baggage</p>
        <p class="mb-1"><i class="bi bi-lock"></i> Cabin : 7 kg per adult</p>
        <p class="mb-0"><i class="bi bi-suitcase"></i> Check-in : 15 kg per adult</p>
      </div>
    </div>
        </div>
      
      <div class="text-center my-3">
        <span class="layover">Change of Planes ? 13h 40m layover in Lucknow</span>
      </div>

      <div class="divider-line"></div>

      <!-- Flight 2 -->
      
    </div>

    <!-- Price Section -->
    <div class="price-section">
      <div>
        <h5 class="mb-0">?11,155</h5>
        <small class="text-success">Extra ?535 Off</small>
      </div>
      <div class="d-flex gap-2">
        <button class="lock-btn"><i class="bi bi-lock-fill"></i> Lock Price @?609</button>
              <a href="flightBooking.jsp?flightName=<%=f.getFlightName()%>&source=<%=f.getSource()%>&destination=<%=f.getDestination()%>&date=<%=f.getDate()%>&price=<%=f.getPrice()%>&startTime=<%=f.getStartTime()%>&reachTime=<%=f.getReachTime()%>&duration=<%=f.getDuration()%>"
         class="btn btn-primary">Book Now</a>

      </div>
    </div>
  </div>

  <%
        }
    } else {
  %>
      <div class="alert alert-warning text-center">No flights available for your search.</div>
  <%
    }
  %>
</div>



    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">
  <script src="https://cdn.jsdelivr.net/npm/swiper@11/swiper-bundle.min.js"></script>
  <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>

  <script>
   
  </script>

</body>
</html>
