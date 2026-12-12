#include "leetcode.h"
#include "test_util.h"

static int valid(char **b)
{
    for (int i = 0; i < 9; i++) {
        int row = 0, col = 0, box = 0;
        for (int j = 0; j < 9; j++) {
            char rc = b[i][j], cc = b[j][i];
            if (rc < '1' || rc > '9' || cc < '1' || cc > '9') {
                return 0;
            }
            row |= 1 << (rc - '1');
            col |= 1 << (cc - '1');
        }
        if (row != 0x1FF || col != 0x1FF) {
            return 0;
        }
        int br = (i / 3) * 3, bc = (i % 3) * 3;
        for (int r = br; r < br + 3; r++) {
            for (int c = bc; c < bc + 3; c++) {
                char v = b[r][c];
                if (v < '1' || v > '9') {
                    return 0;
                }
                box |= 1 << (v - '1');
            }
        }
        if (box != 0x1FF) {
            return 0;
        }
    }
    return 1;
}

static char **load(const char *const *rows)
{
    char **b = (char **)malloc(sizeof(char *) * 9);
    int *cols = (int *)malloc(sizeof(int) * 9);
    (void)cols;
    for (int i = 0; i < 9; i++) {
        b[i] = (char *)malloc(10);
        memcpy(b[i], rows[i], 10);
    }
    return b;
}

static void free_board(char **b)
{
    for (int i = 0; i < 9; i++) {
        free(b[i]);
    }
    free(b);
}

int main(void)
{
    static const char *const puzzle1[9] = {
        "53..7....", "6..195...", ".98....6.", "8...6...3", "4..8.3..1",
        "7...2...6", ".6....28.", "...419..5", "....8..79"};
    static const char *const answer1[9] = {
        "534678912", "672195348", "198342567", "859761423", "426853791",
        "713924856", "961537284", "287419635", "345286179"};

    char **b = load(puzzle1);
    int cols[9] = {9, 9, 9, 9, 9, 9, 9, 9, 9};
    solveSudoku(b, 9, cols);
    CHECK(valid(b));
    for (int i = 0; i < 9; i++) {
        CHECK_STR_EQ(b[i], answer1[i]);
    }
    free_board(b);

    /* 只有少量空格的盘面：填完后仍是合法终局 */
    static const char *const puzzle2[9] = {
        "123456789", "456789123", "789123456", "231564897", "564897231",
        "897231564", "312645978", "645978312", "978312645"};
    char **b2 = load(puzzle2);
    int cols2[9] = {9, 9, 9, 9, 9, 9, 9, 9, 9};
    solveSudoku(b2, 9, cols2);
    CHECK(valid(b2));
    free_board(b2);

    puts("37. Sudoku Solver: OK");
    return 0;
}
