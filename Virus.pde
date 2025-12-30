
boolean isRunning = false; // Flag untuk toggle jalan/stop
ArrayList<BezierCurve> curves;

// Phyllotaxis parameters
float goldenAngle = 137.5; // Golden angle in degrees
float scaleFactor = 6; // Controls spacing between dots

ArrayList<BezierCurve> allCurves;
ArrayList<ArrayList<BezierCurve>> patterns;


int cols = 5;
int rows =4;

boolean phyllotaxisMode = false;
float [][] gridPositions;
float [][] phyllPositions;

void setup(){
  fullScreen(P2D);
  background(0);
  hint(ENABLE_STROKE_PURE);
  smooth();

  allCurves = new ArrayList<BezierCurve>();
  patterns = new ArrayList<ArrayList<BezierCurve>>();
  
  int curvesPerPattern = 80;
  int totalPatterns = cols * rows; // 20 pattern
  
  gridPositions = new float[totalPatterns][2];
  phyllPositions = new float[totalPatterns][2];

  float spacingX = width / cols;
  float spacingY = height / rows;
  
  int patternIndex = 0;
  
  //Nested loop untuk grid
  
  for(int col =0; col < cols ; col++){
    for(int row=0; row<rows;row++){
      
      float centerX = spacingX * col + spacingX /2;
      float centerY = spacingY * row + spacingY /2;
      
      gridPositions[patternIndex][0] = centerX;
      gridPositions[patternIndex][1] = centerY;
      
      //Hitung posisi phyllotaix
      float phyllAngle = radians(patternIndex * goldenAngle);
      float phyllRadius = min(width,height)*0.35 * sqrt(patternIndex) /sqrt(totalPatterns);
      
      float phyllX = width/2 + phyllRadius * cos (phyllAngle);
      float phyllY = height/2 + phyllRadius * sin (phyllAngle);
      
      phyllPositions[patternIndex][0] = phyllX;
      phyllPositions[patternIndex][1] = phyllY;
      
      //Buat ArrayList untuk pattern ini
      ArrayList<BezierCurve> patternCurves = new ArrayList<BezierCurve>();
      float baseHue = map(patternIndex,0,totalPatterns,0,255);
      
      
for(int i = 0; i < curvesPerPattern; i++){
    // Phyllotaxis formula
    float angle = radians(i * goldenAngle);
    float radius = scaleFactor * sqrt(i);

    // Calculate position using phyllotaxis pattern
    float x = centerX + radius * cos(angle);
    float y = centerY + radius * sin(angle);

    // Use phyllotaxis position for both anchor points
    // Anchor 1: slightly offset outward
    float anchor1x = x + (radius * 0.3) * cos(angle);
    float anchor1y = y + (radius * 0.3) * sin(angle);

    // Anchor 2: slightly offset inward (toward center)
    float anchor2x = x - (radius * 0.3) * cos(angle);
    float anchor2y = y - (radius * 0.3) * sin(angle);

    // Generate color based on position in spiral
    float hue = (baseHue + map(i, 0, curvesPerPattern, 0, 50))%255;
    color c = color(hue, random(150, 255), random(150, 255));

    // Control point starts at center
    BezierCurve curve = new BezierCurve(anchor1x, anchor1y, anchor2x, anchor2y,
                               centerX, centerY,
                               random(3, 8), random(3, 8), c);
allCurves.add(curve);
patternCurves.add(curve);
  }      
  patterns.add(patternCurves);
  patternIndex++;
      
    }
  }

  
}

void draw(){
  // Hanya jalan jika isRunning true
  
      noStroke();
    fill(0,60); // Increased alpha from 20 to 60 for faster fade
    rect(0,0,width,height);
    
    float lerpSpeed = 0.05;
    
    for(int i=0; i<patterns.size();i++){
    ArrayList<BezierCurve> pattern = patterns.get(i);
    
    //Tentukan target posisi berdasarkan mode
    float targetX = phyllotaxisMode ? phyllPositions[i][0] : gridPositions[i][0];
    float targetY = phyllotaxisMode ? phyllPositions[i][1] : gridPositions[i][1];
    
    //Update center untuk semua kurva dalam pattern
    for(BezierCurve curve: pattern){
      curve.centerX = lerp(curve.centerX,targetX,lerpSpeed);
      curve.centerY = lerp(curve.centerY,targetY,lerpSpeed);
      
      curve.updateControlPoint();
    }
    }

    for(BezierCurve curve: allCurves){
    
      curve.display();
    }
  
  if (isRunning) {
    for(BezierCurve curve: allCurves){
      curve.update();
    }
  }
}

void mousePressed() {
  isRunning = !isRunning; // Toggle state
}

void keyPressed(){
  
  if(key == 'a' || key == 'A'){
    phyllotaxisMode = !phyllotaxisMode;
  }
  
}
