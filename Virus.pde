
boolean isRunning = false;
Grid grid;

float cellSize = 200; // Ukuran cell

void setup(){
  fullScreen(P2D);
  background(0);
  hint(ENABLE_STROKE_PURE);
  smooth();

  // Create grid dengan cells yang memenuhi layar
  grid = new Grid(cellSize);

  // Populate semua cell dengan phyllotaxis langsung saat run
  grid.populateAll();
}

void draw(){
  // Fade effect (selalu aktif)
  noStroke();
  fill(0, 60);
  rect(0, 0, width, height);

  // Update cuma jika isRunning true
  if (isRunning) {
    grid.update();
  }

  // Display selalu jalan
  grid.display();
}

void mousePressed() {
  // Kosong
}

void keyPressed() {
  // Toggle animation saat tombol A atau a ditekan
  if (key == 'a' || key == 'A') {
    isRunning = !isRunning;
  }
}
