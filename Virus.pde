
boolean isRunning = false; // Flag untuk toggle jalan/stop
ArrayList<BezierCurve> curves;

// Phyllotaxis parameters
float goldenAngle = 137.5; // Golden angle in degrees
float scaleFactor = 8; // Controls spacing between dots

void setup(){
  fullScreen(P2D);
  background(0);
  hint(ENABLE_STROKE_PURE);
  smooth();

  curves = new ArrayList<BezierCurve>();
  int numberCurves = 150;

  float centerX = width / 2;
  float centerY = height / 2;

  for(int i = 0; i < numberCurves; i++){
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
    float hue = map(i, 0, numberCurves, 0, 255);
    color c = color(hue, random(150, 255), random(150, 255));

    // Control point starts at center
    curves.add(new BezierCurve(anchor1x, anchor1y, anchor2x, anchor2y,
                               centerX, centerY,
                               random(3, 8), random(3, 8), c));
  }
}

void draw(){
  // Hanya jalan jika isRunning true
  if (isRunning) {
    noStroke();
    fill(0,60); // Increased alpha from 20 to 60 for faster fade
    rect(0,0,width,height);
    for(BezierCurve curve: curves){
      curve.update();
      curve.display();
    }
  }
}

void mousePressed() {
  isRunning = !isRunning; // Toggle state
}
