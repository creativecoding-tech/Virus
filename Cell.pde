// ============================================
// CLASS Cell
// ============================================
class Cell {
  float x, y;      // Posisi cell
  float size;      // Ukuran cell (99)
  int col, row;
  ArrayList<BezierCurve> curves;  // Kurva dalam cell
  boolean populated; // Apakah cell sudah diisi pola phyllotaxis

  Cell(float x, float y, float size, int col, int row) {
    this.x = x;
    this.y = y;
    this.size = size;
    this.col = col;
    this.row = row;
    this.curves = new ArrayList<BezierCurve>();
    this.populated = false;
  }

  // Method untuk mengisi cell dengan pola phyllotaxis
  void populateWithPhyllotaxis() {
    if (populated) return; // Jangan populate ulang kalau sudah

    float centerX = getCenterX();
    float centerY = getCenterY();

    // Phyllotaxis parameters (sama seperti main)
    float goldenAngle = 137.5;
    float scaleFactor = 8;
    int numberCurves = 150;

    // Scale factor untuk memperkecil pola agar muat dalam cell
    float maxRadiusOriginal = scaleFactor * sqrt(numberCurves);
    float scaleRatio = (size / 2) / maxRadiusOriginal;

    // Max movement radius untuk control point
    float maxMoveRadius = (size / 2) * 0.8;

    for (int i = 0; i < numberCurves; i++) {
      float angle = radians(i * goldenAngle);
      float radius = scaleFactor * sqrt(i);
      float scaledRadius = radius * scaleRatio;

      float px = centerX + scaledRadius * cos(angle);
      float py = centerY + scaledRadius * sin(angle);

      float anchor1x = px + (scaledRadius * 0.3) * cos(angle);
      float anchor1y = py + (scaledRadius * 0.3) * sin(angle);
      float anchor2x = px - (scaledRadius * 0.3) * cos(angle);
      float anchor2y = py - (scaledRadius * 0.3) * sin(angle);

      float hue = map(i, 0, numberCurves, 0, 255);
      color c = color(hue, random(150, 255), random(150, 255));

      BezierCurve curve = new BezierCurve(anchor1x, anchor1y, anchor2x, anchor2y,
                                           centerX, centerY,
                                           random(3, 8), random(3, 8), c);
      curve.setMaxMoveRadius(maxMoveRadius);
      curves.add(curve);
    }

    populated = true;
  }

  void update() {
    for (BezierCurve curve : curves) {
      curve.update();
    }
  }

  void display() {
    // Draw rectangle boundary dengan stroke putih
    stroke(255);
    strokeWeight(1);
    noFill();
    rect(x, y, size, size);

    // Display curves kalau sudah populated
    for (BezierCurve curve : curves) {
      curve.display();
    }
  }

  float getCenterX() {
    return x + size / 2;
  }

  float getCenterY() {
    return y + size / 2;
  }
}
