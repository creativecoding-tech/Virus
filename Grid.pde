// ============================================
// CLASS Grid
// ============================================
class Grid {
  ArrayList<Cell> cells;
  float cellSize;
  int cols, rows;

  Grid(float cellSize) {
    this.cellSize = cellSize;
    this.cells = new ArrayList<Cell>();

    // Hitung jumlah kolom dan baris yang muat di layar
    this.cols = floor(width / cellSize);
    this.rows = floor(height / cellSize);

    // Buat grid yang memenuhi layar
    for (int j = 0; j < rows; j++) {
      for (int i = 0; i < cols; i++) {
        float x = i * cellSize;
        float y = j * cellSize;
        cells.add(new Cell(x, y, cellSize, i, j));
      }
    }
  }

  void update() {
    for (Cell cell : cells) {
      cell.update();
    }
  }

  void display() {
    for (Cell cell : cells) {
      cell.display();
    }
  }

  void populateAll() {
    for (Cell cell : cells) {
      cell.populateWithPhyllotaxis();
    }
  }
}
