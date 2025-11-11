<%@ page import="java.util.*, flightbook.Hotel" %>
<%
List<Hotel> hotels = (List<Hotel>) request.getAttribute("hotels");
%>

<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <title>Available Hotels</title>
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
  <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css" rel="stylesheet">
  <style>
    body {
      background-color: #f3f6fb;
      font-family: "Goudy Bookletter 1911", sans-serif;
    }
    .hotel-card {
      background: #fff;
      border-radius: 10px;
      overflow: hidden;
      box-shadow: 0 2px 10px rgba(0,0,0,0.1);
      transition: all 0.3s ease;
      border: 2px solid #d7e6f5;
    }
    .hotel-card:hover {
      transform: scale(1.02);
      box-shadow: 0 6px 18px rgba(0,0,0,0.15);
    }
    .hotel-img {
      width: 100%;
      height: 230px;
      object-fit: cover;
    }
    .hotel-info {
      padding: 15px 20px;
    }
    .hotel-name {
      font-weight: 700;
      color: #333;
    }
    .hotel-rating {
      font-size: 0.95rem;
      color: #198754;
      font-weight: 600;
    }
    .hotel-price {
      font-size: 1.2rem;
      color: #000;
      font-weight: 700;
    }
    .hotel-old-price {
      text-decoration: line-through;
      color: #c82333;
      font-size: 0.9rem;
    }
    .hotel-facilities {
      background: #f8fbff;
      border-radius: 8px;
      padding: 8px 12px;
      font-size: 0.9rem;
      color: #333;
      display: flex;
      align-items: center;
      gap: 6px;
      margin-bottom: 6px;
    }
    .hotel-services span {
      background-color: #e7f3ff;
      color: #0078d7;
      padding: 4px 10px;
      border-radius: 15px;
      font-size: 0.85rem;
      margin-right: 6px;
    }
    .book-btn {
      background: #0078d7;
      border: none;
      border-radius: 30px;
      color: #fff;
      padding: 8px 18px;
      font-weight: 600;
      transition: 0.3s;
    }
    .book-btn:hover {
      background: #005fa3;
    }
  </style>
</head>
<body>

<div class="container-fluid mt-4">
  <h3 class="text-center mb-4 fw-bold text-primary">Available Hotels</h3>

  <div class="row justify-content-center">
  <%
    if (hotels != null && !hotels.isEmpty()) {
        for (Hotel h : hotels) {
  %>
    <div class="col-md-10 mb-4">
      <div class="hotel-card">
        <div class="row g-0 align-items-center">

          <!-- Hotel Image -->
          <div class="col-md-4">
            <img src="images/small-hotel-room-interior-with-double-bed-bathroom_1262-12489.jpg" alt="Hotel Image" class="hotel-img">
          </div>

          <!-- Hotel Details -->
          <div class="col-md-8">
            <div class="hotel-info">
              <div class="d-flex justify-content-between align-items-start">
                <div>
                  <h5 class="hotel-name"><%= h.getHotelName() %></h5>
                  <p class="mb-1 text-muted small"><i class="bi bi-geo-alt"></i> <%= h.getCity() %></p>
                </div>
                <div class="text-end mb-5 ">
                  <span class="hotel-rating"><i class="bi bi-star-fill text-warning"></i> <%= h.getRatings() %> / 5</span><br>
                  <small class="text-muted">(305 reviews)</small>
                </div>
              </div>

              

              <div class="d-flex justify-content-between align-items-center border p-4 rounded ">
                <div>
                  <p class="mb-1 fw-semibold">Superior Room <i class="bi bi-dot"></i> 216 sq.ft</p>
                  <div class="hotel-services">
                    <span><i class="bi bi-cup-hot"></i> Free Breakfast</span>
                    <span><i class="bi bi-check2-circle"></i> Free Cancellation</span>
                    <span><i class="bi bi-percent"></i> 20% Off F&B</span>
                  </div>
                </div>
                <div class="text-end">
                  <p class="hotel-old-price mb-0"><i class="bi bi-currency-rupee"></i> 18,571</p>
                  <p class="hotel-price mb-1"><i class="bi bi-currency-rupee"></i><%= h.getPrice() %> <span class="text-muted small">/ night</span></p>
                  <p class="text-success small mb-1">+ <i class="bi bi-currency-rupee"></i>2,340 Taxes & Fees</p>
                  <a href="#" class="btn btn-outline-dark w-100 mt-3">Book Now</a>
                </div>
              </div>
            </div>
          </div>

        </div>
      </div>
    </div>
  <%
        }
    } else {
  %>
    <div class="col-12 text-center mt-5">
      <h5 class="text-secondary">No hotels found for your search.</h5>
    </div>
  <%
    }
  %>
  </div>
</div>

</body>
</html>
