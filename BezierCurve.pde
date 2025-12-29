// ============================================
// CLASS BezierCurve
// ============================================
class BezierCurve {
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
  float maxX, maxY;
  float centerX, centerY; // Center reference untuk control point movement
  float maxMoveRadius; // Maximum radius for control point movement

  // Warna dan style
  color strokeColor;
  float strokeWeightVal = 10;

  // Constructor
  BezierCurve(float a1x, float a1y, float a2x, float a2y,
              float cpX_start, float cpY_start,
              float sx, float sy, color c) {
    this.anchor1x = a1x;
    this.anchor1y = a1y;
    this.anchor2x = a2x;
    this.anchor2y = a2y;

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

    // Set batas gerak ke tengah layar secara default
    this.maxX = width/2;
    this.maxY = height;

    // Set center dan max radius untuk control point movement
    this.centerX = cpX_start;
    this.centerY = cpY_start;
    this.maxMoveRadius = min(width, height) * 0.4; // Default untuk full screen
  }

  // Method untuk set batas gerak control point
  void setMaxBounds(float mx, float my) {
    this.maxX = mx;
    this.maxY = my;
  }

  // Method untuk set max movement radius (untuk scaling ke cell size)
  void setMaxMoveRadius(float maxR) {
    this.maxMoveRadius = maxR;
  }

  // Method untuk update posisi control point dengan ease-in-out
  void update() {
    float cycleDuration = 1000; // Frame per cycle (mengembang + menyusut)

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
    moveRadius = easedT * maxMoveRadius;

    // Update posisi dengan rotasi spiral (menggunakan center reference)
    angle += 0.02;
    cpX = centerX + moveRadius * cos(angle);
    cpY = centerY + moveRadius * sin(angle);
  }

  // Method untuk menggambar kurva
  void display() {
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
