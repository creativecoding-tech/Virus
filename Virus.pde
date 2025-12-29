
boolean isRunning = false;
Grid grid;

float cellSize = 200; // Ukuran cell

void setup(){
  fullScreen(P2D);
  background(0);
  hint(ENABLE_STROKE_PURE);
  smooth();

  // Create grid dengan 1 cell di tengah
  grid = new Grid(cellSize);
}

void draw(){
  // Hanya jalan jika isRunning true
  if (isRunning) {
    noStroke();
    fill(0, 60);
    rect(0, 0, width, height);

    grid.update();
    grid.display();
  } else {
    // Kalau belum running, tetap display grid (rectangle saja)
    grid.display();
  }
}

void mousePressed() {
  // Populate semua cell dengan phyllotaxis saat pertama klik
  grid.populateAll();
  // Toggle animation
  isRunning = !isRunning;
}
