#include "test_util.h"

int totalNQueens(int n);

static int rn, rcnt;
static int rcol[16];

static void rrec(int row)
{
    if (row == rn) {
        rcnt++;
        return;
    }
    for (int c = 0; c < rn; c++) {
        int ok = 1;
        for (int r = 0; r < row; r++) {
            int d = rcol[r] - c;
            if (d < 0) {
                d = -d;
            }
            if (rcol[r] == c || d == row - r) {
                ok = 0;
                break;
            }
        }
        if (ok) {
            rcol[row] = c;
            rrec(row + 1);
        }
    }
}

static void check_case(int n, int expect)
{
    rn = n;
    rcnt = 0;
    rrec(0);
    CHECK_EQ_INT(rcnt, expect);
    CHECK_EQ_INT(totalNQueens(n), rcnt);
}

int main(void)
{
    check_case(1, 1);
    check_case(2, 0);
    check_case(3, 0);
    check_case(4, 2);
    check_case(5, 10);
    check_case(6, 4);
    check_case(7, 40);
    check_case(8, 92);
    check_case(9, 352);

    puts("52. N-Queens II: OK");
    return 0;
}
