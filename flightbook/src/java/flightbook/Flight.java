package flightbook;

public class Flight {
    private int id;
    private String flightName;
    private String source;
    private String destination;
    private String date;
    private double price;
    private String startTime;
    private String reachTime;
    private String duration;
    private String flightImage;

    public int getId() { return id; }
    public void setId(int id) { this.id = id; }

    public String getFlightName() { return flightName; }
    public void setFlightName(String flightName) { this.flightName = flightName; }

    public String getSource() { return source; }
    public void setSource(String source) { this.source = source; }

    public String getDestination() { return destination; }
    public void setDestination(String destination) { this.destination = destination; }

    public String getDate() { return date; }
    public void setDate(String date) { this.date = date; }

    public double getPrice() { return price; }
    public void setPrice(double price) { this.price = price; }
    
    public String getStartTime() { return startTime; }
    public void setStartTime(String startTime) { this.startTime = startTime; }

    public String getReachTime() { return reachTime; }
    public void setReachTime(String reachTime) { this.reachTime = reachTime; }

    public String getDuration() { return duration; }
    public void setDuration(String duration) { this.duration = duration; }

    
    public String getFlightImage() {
        return flightImage;
    }

    public void setFlightImage(String flightImage) {
        this.flightImage = flightImage;
    }
    }
