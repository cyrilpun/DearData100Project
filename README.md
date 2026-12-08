Movement Map 

About the project:
How does my daily movement patterns vary between university and non-university days? 

Project overview:

My Dear Data 100 project, Movement Map is an interactive data sketch that visualises the  data I collected of the physical activities I was involved in days of observation. Each physical activities has been organised into 5 category that I am most often involved in such as gym, sports, cardio, recovery and commute. It explores my daily physical activities, how I spend my time moving, how long different actitivities last and how much effort I gave for that particular activity. My visualisation also compares activities recorded on university and non-university days.

Data Collection: 

I have collected 121 observations in total as I have recorded information such as activity, category, duration, effort and day type. 

Initially, the project was intended to include activities that were sedentary to also focus on when I am more active or less active in comparision to the days I have classes and days I don't. Eventually, I stopped recording as I felt collecting this type of data alongside my movement data difficult and inconsistent. This is the reason why the dataset includes some sedentary observations at the very beginning which I have filtered it out from my sketch using my code in Processing. 

The dataset contains:

- 62 university day physical activity observations 
- 50 non-univeristy day physical activity observations
- 9 sedentary observations excluded from the visualisation 

The final sketch displays 112 physical activity observations. 

Sedentary activites were excluded because they were not recorded consistently enough to support a meaningful comparison. 

Visual Representation:

Each circle represents one physical activity observation. The following properties of the circles represent: 
- Colour: Activity category 
- Size: Activity duration 
- Outline thickness: Effort level 
- Position: Day type 

How it works? 

MovementMap.pde loads the CSV dataset from Movement_Data.csv where it creates activity objects, positions observtions and manages the animation and interactions. 

MovementActivity.pde defines the class uesed to represent individual activity observations. The file contains each object storing information and includes methods for displaying, moving and detecting mouse interaction. 

Interacting with the sketch:

When the sketch runs, the circles will move from scattered positions into their organised grid positions. 

Pressing SPACE will replay the animation. 

Moving the mouse over a circle will display an information panel showing the contents and the details of that activity, including its name, category, duration, effort and day type. 

How to run it and what to do?

1. Open the MovementMap sketch in Processing. 
2. Ensure Movment_Data.csv file is inside the sketch's data folder. 
3. Click Run 
4. Press SPACE to replay the animation or hover over the circles to inspect individual observations. 