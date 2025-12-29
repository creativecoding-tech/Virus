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

    // Buat 2 cell berdampingan di tengah layar
    int numCells = 1;
    float totalWidth = numCells * cellSize;
    float startX = (width - totalWidth) / 2;
    float centerY = (height - cellSize) / 2;

    for (int i = 0; i < numCells; i++) {
      float x = startX + i * cellSize;
      cells.add(new Cell(x, centerY, cellSize, i, 0));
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
