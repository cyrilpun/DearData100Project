Table movementData;

// Store all activity objects for interactivity 
ArrayList<MovementActivity>activities = new ArrayList<MovementActivity>(); 
int universityCount = 0; // Number of university observations 

void setup() {
  size(900, 1100);
  background(245);

  //Load the csv data
  movementData = loadTable("Movement_Data.csv", "header");
  // Check number of observations and columns from the console 
  println("Number of observations: " + movementData.getRowCount());
  println("Number of columns: " + movementData.getColumnCount());

  // Read every observation in the CSV
   universityCount = 0;
  int nonUniversityCount = 0;
  int sedentaryCount = 0;

  int universityVisualCount = 0;
  int nonUniversityVisualCount = 0;

  // Count the observations before drawing
  for (int i = 0; i < movementData.getRowCount(); i++) {

    // Get the current row
    TableRow row = movementData.getRow(i);

    //Read information from that row
    String category = row.getString("Category");
    String dayType = row.getString("Type").trim(); // Remove trailing space 

    // Count observations by category and day type
    if (category.equals("Sedentary")) {
      sedentaryCount++;
    } else if (dayType.equals("university")) {
      universityCount++;
    } else if (dayType.equals("non university")) {
      nonUniversityCount++;
    }
  }

  // Create activity objects and calculate grid positions 
  for (int i =0; i < movementData.getRowCount(); i++) {

    // Get the current row
    TableRow row = movementData.getRow(i);

    // Read the activity information
    String activity = row.getString("Activity");
    String category = row.getString("Category");
    int duration = row.getInt("Duration(min)");
    int effort = row.getInt("Effort");
    String dayType = row.getString("Type").trim();

    //Only process non-sedentary observations with a valid day type 
    if (!category.equals("Sedentary") && 
    (dayType.equals("university") || dayType.equals("non university"))) {

      // Create an activity object using CSV values
      MovementActivity currentActivity = new MovementActivity(activity, category, duration, effort, dayType);

      //Calculate the position of this activity circle
      int column = 0;
      int rowNumber = 0;
      float x = 0;
      float y = 0;

      if (dayType.equals("university")) {
        column = universityVisualCount % 13;
        rowNumber = universityVisualCount / 13;

        x = 40 + column * 50;
        y = 180 + rowNumber * 55;

        universityVisualCount++;
      } else if (dayType.equals("non university")) {
        column = nonUniversityVisualCount % 13;
        rowNumber = nonUniversityVisualCount / 13;

        x = 40 + column * 50;
        int universityRows = (universityCount + 12) / 13;
        y = 180 + universityRows * 55 + 40 + rowNumber * 55;

        nonUniversityVisualCount++;
      }

      // Store the circle position inside the activity object 
      currentActivity.x = x;
      currentActivity.y = y;
      
      // Store the object in the ArrayList 
      activities.add(currentActivity);
    }
  }

  // Display observation counts in the console
  println("University observations: " + universityCount);
  println("Non-university observations: " + nonUniversityCount);
  println("Sedentary observations: " + sedentaryCount);
  // Check how many activity objects were stored 
  println("Activity objects stored: " + activities.size());
}

void draw() {
  
  // Clear the previous frame before drawing the next one 
  background(245);
  
  // Redraw the fixed visual elements
  displayStaticElements();
  
  for (MovementActivity activity : activities) {
    // Update the activity's postion toward its grid destination 
    activity.updatePosition(); 
    activity.displayAnimated();
  }
  
  // Check which activity the mouse is currently hovering over  
  MovementActivity hoveredActivity = null;
  // Loop through activity objects
  for (MovementActivity activity : activities) {
    if (activity.isMouseOver()) {
      hoveredActivity = activity;
      break; // Stop searching if activity has been found 
    }
  }
     
    // Display the newly hovered activity while hovering 
    if (hoveredActivity != null) {
      displayActivityInfo(hoveredActivity); // Display its contents 
    }
}

// Display information about the hovered activity 
void displayActivityInfo(MovementActivity activity) {
  
  // Draw the information panel background 
  stroke(220, 80, 80); // Draw a light panel with a red border 
  strokeWeight(2);
  fill(255, 247, 240);
  rect(710, 675, 190, 125, 10);
  
  // Align the information to the left
  textAlign(LEFT);
  fill(30);
  
  // Panel heading 
  fill(190, 55, 55); // Highlight the panel heading in red 
  textSize(11);
  text("Activity Details", 720, 690);
  // Restore the dark colour for the remaining details
  fill(30); 
  
  // Activity name 
  textSize(16);
  text(activity.activity, 720, 715); 
  
  // Activity details
  textSize(12);
  text("Category: " + activity.category, 720, 737);
  text("Duration: " + activity.duration + " min", 720, 754);
  text("Effort: " + activity.effort + "/5", 720, 771);
  text("Day type: " + activity.dayType, 720, 788); 
  
}

// Display the headings and legends 
void displayStaticElements() {
  // Project main title
  fill(30);
  textSize(28);
  text("Movement Map", 40, 60);
  
  // Project subtitle
  textSize(14);
  fill(90);
  text("Exploring my daily physical activities, time and effort", 40, 90);
  
  // Keyboard interaction instruction 
  textSize(12);
  fill(190, 55, 55); // Highlight the keyboard interaction instruction
  text("Press SPACE to replay the animation ", 40, 110);
  
  // Day type headings
  fill(30);
  textSize(18);
  text("University Days", 40, 140);
  
  // Calculate where the non-university section begins
  int universityRows = (universityCount + 12) / 13;
  float nonUniversityStartY = 180 + universityRows * 55 + 40;
  // Display heading above the first row of circles 
  text("Non-University Days", 40, nonUniversityStartY - 30);
  
  // Activity category legend heading
  noStroke();
  fill(30);
  textSize(16);
  text("Activity Categories", 760, 65);

  // Gym
  fill(220, 80, 80);
  ellipse(770, 110, 12, 12);
  fill(30);
  textSize(12);
  text("Gym", 785, 114);

  // Sports
  fill(70, 130, 180);
  ellipse(770, 145, 12, 12);
  fill(30);
  text("Sports", 785, 149);

  // Cardio
  fill(240, 170, 60);
  ellipse(770, 180, 12, 12);
  fill(30);
  text("Cardio", 785, 184);

  // Commute
  fill(90, 170, 110);
  ellipse(770, 215, 12, 12);
  fill(30);
  text("Commute", 785, 219);

  // Recovery
  fill(150, 110, 190);
  ellipse(770, 250, 12, 12);
  fill(30);
  text("Recovery", 785, 254);
  
  // Duration legend heading
  fill(30);
  textSize(16);
  text("Activity Duration", 760, 300);

  // Small circle: less than 20 minutes
  fill(130);
  ellipse(770, 330, 15, 15);
  fill(30);
  textSize(12);
  text("< 20 min", 795, 334);

  // Medium circle: 20 to 44 minutes
  fill(130);
  ellipse(770, 370, 25, 25);
  fill(30);
  text("20-44 min", 795, 374);

  // Large circle: 45 minutes or longer
  fill(130);
  ellipse(770, 415, 35, 35);
  fill(30);
  text("45+ min", 795, 419);
  
  // Effort legend heading 
  noStroke();
  fill(30);
  textSize(16);
  text("Activity Effort", 760, 470);
  
  // Effort 1: very light activity 
  fill(130);
  stroke(40);
  strokeWeight(0.5);
  ellipse(770, 505, 20, 20);
  
  noStroke();
  fill(30);
  textSize(12);
  text("1 - Very light", 795, 509);
  
  // Effort 2: light activity 
  fill(130);
  stroke(40);
  strokeWeight(1.125);
  ellipse(770, 540, 20, 20);
  
  noStroke();
  fill(30);
  text("2 - Light", 795, 544);
  
  // Effort 3: moderate activity 
  fill(130);
  stroke(40);
  strokeWeight(1.75);
  ellipse(770, 575, 20, 20);
  
  noStroke();
  fill(30);
  text("3 - Moderate", 795, 579);
  
  // Effort 4: hard activity 
  fill(130);
  stroke(40);
  strokeWeight(2.375);
  ellipse(770, 610, 20, 20);
  
  noStroke();
  fill(30);
  text("4 - Hard", 795, 614);
  
  // Effort 5: very hard activity 
  fill(130);
  stroke(40);
  strokeWeight(3);
  ellipse(770, 645, 20, 20);
  
  noStroke();
  fill(30);
  text("5 - Very hard", 795, 649);
}

// Replay the animation when the Space bar is pressed
void keyPressed() {
  
  if (key == ' ') {
    
    // Reset every activity to a new scattered position 
    for (MovementActivity activity : activities) {
      activity.resetPosition(); // Assign new random starting positions 
    }
  }
}
