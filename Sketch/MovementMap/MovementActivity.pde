// Physical activity observation
class MovementActivity {

  String activity;
  String category;
  int duration;
  int effort;
  String dayType;
  
  // Position of the activity circle 
  float x;
  float y;
  
  // Starting positon of the circle 
  float startX;
  float startY;
  
  // Current position of the circle during animation 
  float currentX;
  float currentY;

  // Initialise an activity object
  MovementActivity(String a, String c, int d, int e, String t) {

    activity = a;
    category = c;
    duration = d;
    effort = e;
    dayType = t;
    
    // Set the circle's initial scattered position 
    resetPosition();
  }


    // Gradually move the circle towards its grid position
    void updatePosition() {
      currentX = currentX + (x - currentX) * 0.03;
      currentY = currentY + (y - currentY) * 0.03;
    } // Move each circle 3% of the remaining distance towards its grid position 
    
    // Reset the circle to a new random starting position 
    void resetPosition() {
      startX = random(40, 650);
      
      if (dayType.equals("university")) {
        startY = random(180, 380);
      } else if (dayType.equals("non university")) {
        startY = random(540, 850);
      }
      
      currentX = startX;
      currentY = startY;
    } 
    
  // Calculate circle size based on activity duration
  int getCircleSize() {

    if (duration < 20) {
      return 15;
    } else if (duration < 45) {
      return 25;
    } else {
      return 35;
    }
  }
  
  // Calculate outline thickness based on effort 
  float getOutlineWeight() {
    
    if (effort <= 0) {
      return 0.5;
    } else {
      return map(effort, 1, 5, 0.5, 3);
    }
  } 
  
  // Display the activity as a circle
  void display(float x, float y) {

    int circleSize = getCircleSize();
    
    // Set the colour using this object's category 
    setCategoryColour();
    
    // Set outline thickness based on effort 
     stroke(40);
     strokeWeight(getOutlineWeight());
     // Draw the cirle using its position and diameter 
    ellipse(x, y, circleSize, circleSize);
  }
  
  // Display the circle at its current animated position
  void displayAnimated() {
    display(currentX, currentY);
  }
  
    // Check whether the mouse is inside this activity circle 
    boolean isMouseOver() {
      // Calculate distance between mouse pointer and the cirle's current centre
      float distance = dist(mouseX, mouseY, currentX, currentY);
      float radius = getCircleSize() / 2.0; // Calculate the radius 
      
      return distance <= radius; // If true, mouse is inside the circle
    }
  
  // Set the colour based on activity category 
  void setCategoryColour() {
    
    if (category.equals("Gym")) {
      fill(220, 80, 80);
    } else if (category.equals("Sports")) {
      fill(70, 130, 180);
    } else if (category.equals("Cardio")) {
      fill(240, 170, 60);
    } else if (category.equals("Commute")) {
      fill(90, 170, 110);
    } else if (category.equals("Recovery")) {
      fill(150, 110, 190);
    } else {
      fill(130, 130, 130);
    }
}
}
