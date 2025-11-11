<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Booking</title>
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
  <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css" rel="stylesheet">

  <style>
    .navbar {
      background-color: #fff;
      box-shadow: 0 2px 6px rgba(0,0,0,0.1);
    }
    .step {
      cursor: pointer;
      font-weight: 500;
      color: #555;
      white-space: nowrap;
    }
    .step.active {
      color: #0d6efd !important;
      font-weight: 600 !important;
    }
    .step::before {
      content: attr(data-step);
      display: inline-block;
      width: 22px;
      height: 22px;
      border-radius: 50%;
      text-align: center;
      line-height: 22px;
      border: 1px solid #bbb;
      margin-right: 6px;
      font-size: 13px;
    }
    .step.active::before {
      background-color: #0d6efd;
      color: #fff;
      border: none;
    }
    .divider {
      margin: 0 8px;
      color: #ccc;
    }
    .logo {
      width: 70px;
      object-fit: contain;
    }
    .content-section {
      display: none;
      margin-top: 30px;
    }
    .content-section.active {
      display: block;
    }

    /* Responsive */
    @media (max-width: 768px) {
      .navbar .container-fluid {
        flex-direction: column;
        align-items: center;
      }
      .steps-container {
        text-align: center;
        flex-wrap: wrap;
        justify-content: center;
      }
      .divider {
        display: none;
      }
      .logo {
        margin-top: 10px;
      }
    }

.flight-card {
      background: #fff;
      border-radius: 12px;
      box-shadow: 0 2px 10px rgba(0,0,0,0.08);
      padding: 24px;
      max-width: 1000px;
      margin: 40px auto;
    }
    .warning-box {
      background-color: #fff8e1;
      border: 1px solid #ffecb3;
      border-left: 5px solid #fbc02d;
      padding: 12px 15px;
      border-radius: 8px;
      font-size: 14px;
      color: #5d4037;
    }
    .flight-header h5 {
      font-weight: 600;
    }
    .airline-logo {
      width: 28px;
      height: 28px;
      object-fit: contain;
      margin-right: 8px;
    }
    .timeline {
      width: 60%;
      height: 2px;
      background-color: #cfcfcf;
      position: relative;
      margin: 10px auto;
    }
    .timeline::before, .timeline::after {
      content: "";
      width: 10px;
      height: 10px;
      background-color: #cfcfcf;
      border-radius: 50%;
      position: absolute;
      top: -4px;
    }
    .timeline::before { left: 0; }
    .timeline::after { right: 0; }
    .baggage i {
      color: #6c757d;
      margin-right: 6px;
    }
    .time {
      font-size: 28px;
      font-weight: 600;
    }
    .airport-code {
      font-weight: 500;
    }
    small.text-muted {
      font-size: 13px;
    }

     .addon-card {
      background-color: #fff;
      background: linear-gradient(to right, #f5f2ff, #ffffff);
      border-radius: 10px;
      border: 1px solid #e0e0e0;
      padding: 20px;
      transition: all 0.3s ease;
      height: 230px;
      display: flex;
      flex-direction: column;
      justify-content: space-between;
 
    }

    .addon-btn{
        width: 65px;
        padding: 5px;
        color: black;
        background: transparent;
        border: 1px solid black;
        border-radius: 3px;
        font-weight: 480;
    }

    .addon-btn :hover{
        background-color: #4F8BA8 !important;
        
    }

    .addon-card:hover {
      box-shadow: 0 4px 10px rgba(0,0,0,0.08);
      transform: translateY(-3px);
    }

    .addon-title {
      font-weight: 600;
      font-size: 1.1rem;
    }

    .addon-price {
      font-weight: 700;
      font-size: 1.4rem;
    }

    .addon-desc {
      font-size: 0.9rem;
      color: #333;
    }

    .addon-card .btn {
      border-radius: 8px;
    }

    .fare-box {
      background-color: #fff;
      border-radius: 10px;
      border: 1px solid #e0e0e0;
      padding: 15px;
    }

    .fare-header {
      background-color: #fff8f0;
      border-bottom: 1px solid #e0e0e0;
      border-radius: 10px 10px 0 0;
      padding: 10px 15px;
      font-weight: 600;
      display: flex;
      align-items: center;
      gap: 8px;
    }

    .fare-header i {
      color: #ff6600;
      font-size: 20px;
    }

    .fare-details {
      padding: 10px 15px;
    }

    .policy-section {
      background: #fff;
      border-radius: 8px;
      border: 1px solid #ddd;
      margin-top: 10px;
    }

    .policy-header {
      cursor: pointer;
      padding: 10px 15px;
      display: flex;
      justify-content: space-between;
      align-items: center;
      font-weight: 500;
    }

    .policy-header:hover {
      background-color: #f8f9fa;
    }

    .policy-body {
      display: none;
      padding: 10px 15px;
      font-size: 0.9rem;
      color: #555;
    }

    .policy-section.active .policy-body {
      display: block;
    }

    @media (max-width: 768px) {
      .addon-card {
        margin-bottom: 15px;
      }
    }
 
 .legend { display:flex; gap:16px; margin-bottom:18px; padding: 30px; }
    .legend-item { display:flex; gap:8px; align-items:center; color:#666; font-size:14px; }
    .legend-box { width:20px; height:20px; border-radius:4px; border:2px solid #e0e0e0; }
    .legend-box.free { background:#d4f4dd; border-color:#a8e6c1; }
    .legend-box.occupied { background:#f5f5f5; border-color:#d0d0d0; }
    .legend-box.selected { background:#4a90e2; border-color:#4a90e2; }


    .seat-selection-container {
      background:#fff; border-radius:8px; padding:24px;
      box-shadow:0 2px 8px rgba(0,0,0,0.08);
      
    }

   

    .airplane-container {
      background:#f8f9fa; border-radius:18px; padding:30px;
      overflow-x:auto; overflow-y:hidden; white-space:nowrap; scroll-behavior:smooth;
    }

    .airplane-body { display:inline-flex; align-items:flex-start; }
   

    .plane {
  display: flex;
  align-items: center;
  justify-content: center;
  margin: 0 auto;
  background: #fff;
  border-radius: 100px;
  padding: 30px;
  width: fit-content;
  box-shadow: 0 0 10px rgba(0,0,0,0.1);
}
.nose, .tail {
  width: 70px;
  height: 100%;
  background: linear-gradient(to right, #e8f1fb, #fff);
}
.nose { border-top-left-radius: 200px; border-bottom-left-radius: 200px; }
.tail { border-top-right-radius: 200px; border-bottom-right-radius: 200px; background: linear-gradient(to left, #e8f1fb, #fff); }

.column {
  display: flex;
  flex-direction: column;
  align-items: center;
  margin: 0 6px;
}
.row-number {
  font-size: 12px;
  color: #555;
  margin-top: 5px;
}
.seat {
  width: 28px;
  height: 28px;
  margin: 3px 0;
  border-radius: 5px;
  background: #d9d9d9;
  display: flex;
  align-items: center;
  justify-content: center;
  font-size: 11px;
  font-weight: 500;
  color: #222;
  cursor: pointer;
  transition: 0.3s;
}
.seat:hover {
  transform: scale(1.1);
  box-shadow: 0 0 6px rgba(0,0,0,0.2);
}
.seat.selected {
  background-color: #4caf50 !important;
  color: #fff !important;
  border-color: #388e3c;
  transform: scale(1.1);
}
.aisle {
  height: 40px;
}
.toilet {
  width: 60px;
  height: 50px;
  background: #d1c4e9;
  border-radius: 15px;
  margin: 10px;
  display: flex;
  justify-content: center;
  align-items: center;
  font-size: 14px;
  color: #333;
  font-weight: 500;
}
    
    .fli{
        padding-left: 70px;
        padding-right: 70px;
    }
    
      .form-control:focus {
  box-shadow: none !important;   
  border-color: #555 !important; 
}

.form-select{
    border-color: black !important;
}


.traveller-card {
      background: #fff;
      border-radius: 12px;
      box-shadow: 0 0 10px rgba(0,0,0,0.05);
      padding: 20px;
    }
    .alert-box {
      background-color: #fff3cd;
      border: none;
      color: #856404;
      font-size: 14px;
      display: flex;
      align-items: center;
      gap: 10px;
    }
    .form-control, .form-select {
      border: 1.5px solid black !important;
    }
    
    .section-header {
      font-weight: 600;
      font-size: 1.25rem;
    }
    .clear-link {
      color: #fd7e14;
      font-weight: 500;
      cursor: pointer;
      text-decoration: none;
    }
    .clear-link:hover {
      text-decoration: underline;
    }
  </style>
</head>

<body>
    
    <%
String flightName = request.getParameter("flightName");
String source = request.getParameter("source");
String destination = request.getParameter("destination");
String date = request.getParameter("date");
String priceStr = request.getParameter("price");
String startTime = request.getParameter("startTime");
String reachTime = request.getParameter("reachTime");
String duration = request.getParameter("duration");


double baseFare = 0.0;
try {
    if (priceStr != null && !priceStr.isEmpty()) {
        baseFare = Double.parseDouble(priceStr);
    }
} catch (Exception e) {
    baseFare = 0.0;
}
 
%>
    
    
    
    
  <!-- Navigation Bar -->
  <nav class="navbar px-3 py-2">
    <div class="container-fluid d-flex justify-content-between align-items-center flex-wrap">

<div class="d-flex align-items-center">
        <img src="images/1-removebg-preview.png" alt="ixigo" class="logo me-3">
      </div>
      
      <!-- Steps in center -->
      <div class="d-flex align-items-center flex-wrap gap-1 steps-container mx-auto">
        <span class="step active" data-step="1" onclick="showSection('flight')">Flight Selection</span>
        <span class="divider"><i class="bi bi-dash-lg"></i></span>
        <span class="step" data-step="2" onclick="showSection('review')">Review & Traveller Details</span>
        <span class="divider"><i class="bi bi-dash-lg"></i></span>
        <span class="step" data-step="3" onclick="showSection('add')">Add-ons</span>
        <span class="divider"><i class="bi bi-dash-lg"></i></span>
        <span class="step" data-step="4" onclick="showSection('payment')">Payment</span>
      </div>

      <!-- Logo at the end -->

    </div>
  </nav>

 
  <div class="container-fluid mt-4">
    <div id="flight" class="content-section active">
 <div class="flight-card">
 
    <div class="flight-header mb-2">
      <h5 class="mb-0"><%=source%> <i class="bi bi-arrow-right-short"></i> <%=destination%></h5>
      <small class="text-muted"><%=date%> <i class="bi bi-dot"></i> Non-stop <i class="bi bi-dot"></i> 2h 15m <i class="bi bi-dot"></i> Economy</small>
    </div>

    
    

  
    <div class="d-flex align-items-center mt-4">
      <img src="C:\Users\Ishita\Desktop\Sem-3\Ajt-Project\air-india.png" 
           alt="Air India Express" class="airline-logo">
      <span class="fw-semibold"><%=flightName%></span> <span class="text-muted ms-2">| IX 1232</span>
    </div>

  
    <div class="row align-items-center mt-3">

      <div class="col-md-3 align-items-center  ">
        <div class="time "><%=startTime%> </div>
        <small class="text-muted"><%=date%></small><br>
        <span class="airport-code"><%=source%></span><br>
        <small class="text-muted">Chhatrapati Shivaji Maharaj </small><br>
        <small>Terminal 2</small>
      </div>

 
      <div class="col-md-3 text-center">
        <div class="timeline"></div>
        <div class="text-muted small mt-2"><i class="bi bi-clock"></i> <%=duration%></div>
      </div>

      <div class="col-md-3">
        <div class="time"><%=reachTime%></div>
        <small class="text-muted"><%=date%></small><br>
        <span class="airport-code"><%=destination%></span><br>
        <small class="text-muted">Hindon Airport</small>
      </div>

       
      <div class="col-md-3  ">
        <i class="bi bi-bag-fill"></i>
        <span><b>Cabin:</b> 7 kg per adult</span><br>
         <i class="bi bi-suitcase-fill"></i>
         <span><b>Check-in:</b> 15 kg per piece, 1 piece per adult</span>
      </div>
     
    </div>
    </div>

        
<div class="container-fluid">
      <div class="container-fluid mt-4">
  <div class="row justify-content-center">
    <div class="col-md-4 col-lg-10 ">

      <div class="card  p-3 rounded-2  border">
        <div class="d-flex justify-content-between mb-2">
          <h5 class="fw-bold m-0">Fare Summary</h5>
          <span class="text-muted small">1 Traveller</span>
        </div>

        <div class="d-flex justify-content-between mt-3">
          <span class="text-muted">Fare Type</span>
          <span class="text-success fw-semibold">Partially Refundable</span>
        </div>

        <div class="d-flex justify-content-between mt-3">
          <span class="text-muted">Base Fare</span>
          <span class="fw-semibold"><i class="bi bi-currency-rupee me-1"></i><%=priceStr%></span>
        </div>

        <div class="d-flex justify-content-between mt-2">
          <span class="text-muted">Taxes & Fees</span>
          <span class="fw-semibold"><i class="bi bi-currency-rupee me-1"></i>830</span>
        </div>

        <div class="d-flex justify-content-between mt-2">
          <span class="text-muted">Instant Off</span>
          <span class="text-success fw-semibold">-<i class="bi bi-currency-rupee me-1"></i>355</span>
        </div>

        <hr class="my-3">

        <div class="d-flex justify-content-between">
          <h6 class="fw-bold">Total Amount</h6>
          <h6 class="fw-bold"><i class="bi bi-currency-rupee me-1" ></i> 8,365</h6>
        </div>

      </div>
    </div>
  </div>
</div>

    </div>

   <div class="text-end">
  <button class="btn btn-outline-dark my-5 me-4" onclick="showSection('review')">Continue</button>
</div>


  </div>

  
    

         </div>

    <div id="review" class="content-section">
     
 <div class="container-fluid py-4 fli " >

    <h5 class="fw-semibold mb-3">Flexibility with Cleartrip add-ons</h5>

  <div class="row g-3">
     <div class="col-md-6 col-12">
        <div class="addon-card border-primary-subtle" style="border-top: 4px solid #8b5cf6;">
          <div class="d-flex justify-content-between align-items-start">
            <div>
              <span class="text-secondary small d-block">ClearChoice</span>
              <h6 class="addon-title mb-1">Max</h6>
              <p class="addon-price mb-2"><i class="bi bi-currency-rupee me-1"></i>825</p>
              <p class="addon-desc text-success mb-2">
                <i class="bi bi-check-circle me-1"></i>
                <strong>Zero cancellation fees.</strong> Get a full refund on cancellation.
              </p>
              <a href="#" class="small text-decoration-none text-primary fw-semibold">Learn more</a>
            </div>
            <button class=" addon-btn" onclick="toggleAddon(825, this)">Add</button>
          </div>
        </div>
      </div>

      <!-- Plus Plan -->
      <div class="col-md-6 col-12">
        <div class="addon-card border-info-subtle" style="border-top: 4px solid #0ea5e9;">
          <div class="d-flex justify-content-between align-items-start">
            <div>
              <span class="text-secondary small d-block">ClearChoice</span>
              <h6 class="addon-title mb-1">Plus</h6>
              <p class="addon-price mb-2"><i class="bi bi-currency-rupee me-1"></i>238</p>
              <p class="addon-desc text-info mb-2">
                <i class="bi bi-check-circle me-1"></i>
                <strong>Free date change,</strong> even on changing airlines. Pay fare difference if any.
              </p>
              <a href="#" class="small text-decoration-none text-primary fw-semibold">Learn more</a>
            </div>
            <button class=" addon-btn" onclick="toggleAddon(238, this)">Add</button>
          </div>
        </div>
      </div>
    <!-- Fare Type -->
    <div class="mt-4">
      <h6 class="fw-semibold">
        Selected fare type
        <a href="#" class="small text-decoration-none ms-2">Compare all fares</a>
      </h6>

      <div class="fare-box mt-3">
        <div class="fare-header">
          <i class="bi bi-airplane"></i> BLR ? DEL : SAVER
        </div>
        <div class="fare-details row text-muted">
          <div class="col-md-6 col-lg-3"><i class="bi bi-calendar-check me-2"></i>Date change fee from ?3399</div>
          <div class="col-md-6 col-lg-3"><i class="bi bi-bag me-2"></i>7 kg Cabin (1 Pc × 7 kg)</div>
          <div class="col-md-6 col-lg-3"><i class="bi bi-suitcase me-2"></i>15 kg Check-in (1 Pc × 15 kg)</div>
          <div class="col-md-6 col-lg-3"><i class="bi bi-cup-hot me-2"></i>Paid Meal</div>
          <div class="col-md-6 col-lg-3 mt-2"><i class="bi bi-credit-card me-2"></i>Paid Seat</div>
          <div class="col-md-6 col-lg-3 mt-2"><i class="bi bi-x-circle me-2"></i>Cancellation fee from ?4399</div>
        </div>
      </div>

      

      
    </div>


    
      <div class="container-fluid mt-4">
  <div class="row justify-content-center">
    <div class="col-md-12 ">

      <div class="card  p-3 rounded-3" >
        <div class="d-flex justify-content-between mb-2">
          <h5 class="fw-bold m-0">Fare Summary</h5>
          <span class="text-muted small">1 Traveller</span>
        </div>

        <div class="d-flex justify-content-between mt-3">
          <span class="text-muted">Fare Type</span>
          <span class="text-success fw-semibold">Partially Refundable</span>
        </div>

        <div class="d-flex justify-content-between mt-3">
          <span class="text-muted">Base Fare</span>
          <span class="fw-semibold"><i class="bi bi-currency-rupee me-1"></i><%=priceStr%></span>
        </div>

        <div class="d-flex justify-content-between mt-2">
          <span class="text-muted">Taxes & Fees</span>
          <span class="fw-semibold"><i class="bi bi-currency-rupee me-1"></i>830</span>
        </div>

        <div class="d-flex justify-content-between mt-2">
          <span class="text-muted">Instant Off</span>
          <span class="text-success fw-semibold">-<i class="bi bi-currency-rupee me-1"></i>355</span>
        </div>

        <hr class="my-3">

        <div class="d-flex justify-content-between">
          <h6 class="fw-bold">Total Amount</h6>
          <h6 class="fw-bold" id="totalAmount"><i class="bi bi-currency-rupee me-1"></i>4,544</h6>
        </div>

      </div>
    </div>
  </div>
</div>
<input type="hidden" id="baseFare" value="<%= baseFare %>">
    </div>

 

    </div>

   
 <div class="text-end">
  <button class="btn btn-outline-dark my-5 me-4" onclick="showSection('add')">Continue</button>
</div>
    
  </div>

   <div id="add" class="content-section ">

    <div class="container bg-white rounded-4 shadow-sm p-4">
  <!-- Header Tabs & Skip -->
 

  <hr class="mt-0 mb-3">

  <div class="tab-content">

    <!-- Seat Tab -->
    <div class="tab-pane fade show active" id="seat">
     

    <div class="seat-selection-container">
      <div class="legend">
        <div class="legend-item"><div class="legend-box free"></div><span>Free</span></div>
        <div class="legend-item"><div class="legend-box occupied"></div><span>Occupied</span></div>
        
      
      </div>
           <div class="text-center mb-3">
    <label class="fw-semibold me-2  ">Select Number of Seats:</label>
    <select id="seatCount" class="form-select d-inline-block" style="width:130px;">
      <option value="1">1 Seat</option>
      <option value="2">2 Seats</option>
      <option value="3">3 Seats</option>
      <option value="4">4 Seats</option>
    </select>
         </div>
       

      <div class="airplane-container" id="airplaneScroll">
        
<h5 class="mt-4 mb-3 text-center">Select Your Seat (ATR-72)</h5>

<div class="plane position-relative">
  <div class="nose"></div>
  <div id="seatArea" style="display:flex; align-items:center;"></div>
  
  <div class="tail"></div>
</div>

<p class="text-center mt-3"><strong>Selected Seat:</strong> <span id="selectedSeat">None</span></p>

<!-- Booking Form -->

      </div>
       
  
    </div>



     
    </div>

    <div class="container my-4">
  <div class="traveller-card">
    <div class="d-flex justify-content-between align-items-center mb-2">
      <div>
        <h5 class="section-header mb-0">Traveller Details</h5>
        <small class="text-muted">Choose from the saved list or add a new passenger</small>
      </div>
      <span class="text-secondary fw-semibold">Traveller</span>
    </div>

    <!-- Alert -->
    <div class="alert alert-box" role="alert">
      <i class="bi bi-exclamation-triangle-fill"></i>
      Please ensure that your name matches your govt. ID such as Aadhaar, Passport or Driver?s License
    </div>

    <!-- Saved Traveller -->
   

    <!-- Traveller Form -->
    <div class="border rounded p-3">
      <div class="d-flex justify-content-between align-items-center mb-3 p-2">
        <h6 class="fw-semibold mb-0"><i class="bi bi-person-circle me-1"></i> Adult 1</h6>
        <a href="#" class="clear-link">Clear Details</a>
      </div>

      <form class="row g-3 p-2" action="FlightBookingServlet" method="post" id="bookingForm" class =" container mt-4 ">
        <div class="col-md-4 p-2">
          <label class="form-label">Passenger Name</label>
    <input type="text" class="form-control" name="passengerName" required>

        </div>

        <div class="col-md-4 p-2">
           <label class="form-label">Email</label>
    <input type="email" class="form-control" name="email" required>
        </div>

        <div class="col-md-4 p-2">
     <label class="form-label">Mobile</label>
    <input type="text" class="form-control" name="mobile" required>

        </div>

        
<div class="text-center mt-3">
    <button type="submit" class="btn btn-outline-dark btn-lg px-5">Confirm Booking</button>
  </div>
        
      </form>
    </div>
  </div>
</div>
    
   

    <!-- Insurance Tab -->
   
  </div>
</div>

<div class="text-end">
  <button class="btn btn-outline-dark my-5 me-4" onclick="showSection('add')">Continue</button>
</div>
   </div>
    
    

  <script>
    function showSection(id) {
      // Hide all content sections
      document.querySelectorAll('.content-section').forEach(sec => sec.classList.remove('active'));
      document.getElementById(id).classList.add('active');

      // Update active step
      document.querySelectorAll('.step').forEach(step => step.classList.remove('active'));
      const activeStep = document.querySelector(`.step[onclick="showSection('${id}')"]`);
      if (activeStep) activeStep.classList.add('active');
    }
 
 // === CONFIG ===
const seatArea = document.getElementById('seatArea');
const seatCountDropdown = document.getElementById('seatCount');
let selectedSeats = new Set();
let maxSeats = parseInt(seatCountDropdown.value); // default 1

// Example occupied seats (could be fetched from DB)
const occupiedSeats = ['3F1', '5D3', '8B2', '12E4'];

// === CREATE SEAT MAP ===
function createColumn(num) {
  const col = document.createElement('div');
  col.className = 'column';
  const seats = ['F1', 'B2', '-', 'D3', 'E4']; // layout pattern

  seats.forEach(s => {
    if (s === '-') {
      const aisle = document.createElement('div');
      aisle.className = 'aisle';
      col.appendChild(aisle);
    } else {
      const seatId = num + s;
      const seat = document.createElement('div');
      seat.className = 'seat';
      seat.textContent = s;
      seat.setAttribute('data-seat', seatId);

      // Occupied seat styling
      if (occupiedSeats.includes(seatId)) {
        seat.classList.add('occupied');
        seat.style.backgroundColor = '#f5f5f5';
        seat.style.borderColor = '#d0d0d0';
        seat.style.cursor = 'not-allowed';
      } else {
        seat.classList.add('free');
        seat.style.backgroundColor = '#d4f4dd';
        seat.style.borderColor = '#a8e6c1';
        seat.addEventListener('click', () => toggleSeat(seatId, seat));
      }

      col.appendChild(seat);
    }
  });

  const numLabel = document.createElement('div');
  numLabel.className = 'row-number';
  numLabel.textContent = num;
  col.appendChild(numLabel);
  seatArea.appendChild(col);
}

// Generate seat rows
for (let i = 1; i <= 19; i++) createColumn(i);

// === SEAT SELECTION HANDLING ===
function toggleSeat(seatId, seatDiv) {
  if (seatDiv.classList.contains('occupied')) return;

  if (selectedSeats.has(seatId)) {
    selectedSeats.delete(seatId);
    seatDiv.classList.remove('selected');
    seatDiv.style.backgroundColor = '#d4f4dd';
    seatDiv.style.borderColor = '#a8e6c1';
  } else {
    if (selectedSeats.size >= maxSeats) {
      alert(`?? You can only select up to ${maxSeats} seat(s).`);
      return;
    }
    selectedSeats.add(seatId);
    seatDiv.classList.add('selected');
    seatDiv.style.backgroundColor = '#4a90e2';
    seatDiv.style.borderColor = '#4a90e2';
  }

  updateSeatDisplay();
}

// === UPDATE DISPLAY + HIDDEN INPUT ===
function updateSeatDisplay() {
  document.getElementById('selectedSeat').innerText =
    selectedSeats.size > 0 ? Array.from(selectedSeats).join(', ') : 'None';
  document.getElementById('seatNumber').value = Array.from(selectedSeats).join(',');
}

// === CHANGE SEAT LIMIT WHEN DROPDOWN CHANGES ===
seatCountDropdown.addEventListener('change', () => {
  maxSeats = parseInt(seatCountDropdown.value);
  // If already selected more than new limit ? trim selection
  if (selectedSeats.size > maxSeats) {
    alert(`You changed seat limit to ${maxSeats}. Extra seats were deselected.`);
    const extra = Array.from(selectedSeats).slice(maxSeats);
    extra.forEach(id => {
      selectedSeats.delete(id);
      const seatDiv = document.querySelector(`[data-seat='${id}']`);
      if (seatDiv) {
        seatDiv.classList.remove('selected');
        seatDiv.style.backgroundColor = '#d4f4dd';
        seatDiv.style.borderColor = '#a8e6c1';
      }
    });
    updateSeatDisplay();
  }
});
    
    
    let baseFare = parseFloat(document.getElementById("baseFare").value);
  let taxes = 830;
  let discount = 355;
  let addons = 0;

  // Function to update total dynamically
  function updateTotal() {
    let total = baseFare + taxes - discount + addons;
    document.getElementById("totalAmount").innerText = "?" + total.toFixed(2);
  }

  // Function for add/remove button logic
  function toggleAddon(amount, btn) {
    if (btn.classList.contains("added")) {
      addons -= amount;
      btn.classList.remove("added");
      btn.innerText = "Add";
    } else {
      addons += amount;
      btn.classList.add("added");
      btn.innerText = "Remove";
    }
    updateTotal();
  }

  // Initialize total when page loads
  window.onload = updateTotal;
  </script>

</body>
</html>
