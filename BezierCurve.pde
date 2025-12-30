// ============================================
// CLASS BezierCurve
// ============================================
class BezierCurve {
  
  float anchor1OffsetX, anchor1OffsetY;
  float anchor2OffsetX, anchor2OffsetY;
  
    // Anchor points (tetap)
  float anchor1x, anchor1y;
  float anchor2x, anchor2y;

  // Control point (bergerak)
  float cpX, cpY;
  float speedX, speedY;
  float angle; // Direction angle for movement
  float moveRadius; // Current distance from start
  float oscillationTime; // Untuk easing calculation
  boolean expanding; // State: true=mengembang, false=menyusut

  // Batas gerak control point
  float centerX, centerY;

  // Warna dan style
  color strokeColor;
  float strokeWeightVal = 10;

  // Constructor
  BezierCurve(float a1x, float a1y, float a2x, float a2y,
              float cpX_start, float cpY_start,
              float sx, float sy, color c) {
        this.centerX = cpX_start;
        this.centerY = cpY_start;
    this.anchor1OffsetX = a1x - cpX_start;
    this.anchor1OffsetY = a1y - cpY_start;
    this.anchor2OffsetX = a2x - cpX_start;
    this.anchor2OffsetY = a2y - cpY_start;
    
    updateAnchors();

    this.cpX = cpX_start;
    this.cpY = cpY_start;
    this.speedX = sx;
    this.speedY = sy;

    // Random direction for control point movement
    this.angle = random(TWO_PI);
    this.moveRadius = 0;
    this.oscillationTime = 0; // Timer untuk easing
    this.expanding = true; // Start with expanding state

    this.strokeColor = c;

  }
  
  void updateAnchors(){
    anchor1x = centerX + anchor1OffsetX;
    anchor1y = centerY + anchor1OffsetY;
    anchor2x = centerX + anchor2OffsetX;
    anchor2y = centerY + anchor2OffsetY;    
  }
  
  void updateControlPoint(){
   cpX = centerX + moveRadius * cos(angle);
   cpY = centerY + moveRadius * sin(angle);
  }


  // Method untuk update posisi control point dengan ease-in-out
  void update() {
    float maxRadius = min(width, height) * 0.4;
    float cycleDuration = 120; // Frame per cycle (mengembang + menyusut)

    // Update timer
    oscillationTime += 1;
    if (oscillationTime > cycleDuration) {
      oscillationTime = 0;
    }

    // Easing function: Smooth ease-in-out using sine
    // Normalized time 0 to 1
    float t = map(oscillationTime, 0, cycleDuration, 0, TWO_PI);

    // Apply ease-in-out with sine wave
    // sin(t) gives us -1 to 1, map to 0 to 1
    float easedT = (sin(t - HALF_PI) + 1) / 2;

    // Calculate radius with easing
    moveRadius = easedT * maxRadius;

    // Update posisi dengan rotasi spiral
    angle += 0.02;
    updateControlPoint();
    //cpX = centerX + moveRadius * cos(angle);
    //cpY = centerY + moveRadius * sin(angle);
  }

  // Method untuk menggambar kurva
  void display() {
    updateAnchors();
    stroke(strokeColor);
    strokeWeight(strokeWeightVal);

    // Gambar bezier curve
    bezier(anchor1x, anchor1y, cpX, cpY, anchor2x, anchor2y, anchor2x, cpY);
  }

  // Method untuk mengubah warna
  void setColor(color c) {
    this.strokeColor = c;
  }

  // Method untuk mengubah stroke weight
  void setStrokeWeight(float sw) {
    this.strokeWeightVal = sw;
  }
}
