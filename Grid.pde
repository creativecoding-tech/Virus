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

    // Untuk sekarang: 1 cell di tengah layar
    float centerX = (width - cellSize) / 2;
    float centerY = (height - cellSize) / 2;
    cells.add(new Cell(centerX, centerY, cellSize, 0, 0));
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

  // Method untuk populate cell dengan phyllotaxis pada mousePressed
  void populateCell(int index) {
    if (index >= 0 && index < cells.size()) {
      cells.get(index).populateWithPhyllotaxis();
    }
  }

  // Populate semua cells (untuk penggunaan nanti)
  void populateAll() {
    for (Cell cell : cells) {
      cell.populateWithPhyllotaxis();
    }
  }
}
