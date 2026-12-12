#include "test_util.h"

int **fillSpecialGrid(int N);

int main(void)
{
    int i, j;
    int **g;
    int w1[2][2] = {{3, 0}, {2, 1}};
    int w2[4][4] = {{15, 12, 3, 0}, {14, 13, 2, 1}, {11, 8, 7, 4}, {10, 9, 6, 5}};

    g = fillSpecialGrid(0);
    CHECK_EQ_INT(g[0][0], 0);

    g = fillSpecialGrid(1);
    for (i = 0; i < 2; i++) {
        for (j = 0; j < 2; j++) {
            CHECK_EQ_INT(g[i][j], w1[i][j]);
        }
    }

    g = fillSpecialGrid(2);
    for (i = 0; i < 4; i++) {
        for (j = 0; j < 4; j++) {
            CHECK_EQ_INT(g[i][j], w2[i][j]);
        }
    }

    g = fillSpecialGrid(3);
    CHECK_EQ_INT(g[0][0], 63);
    CHECK_EQ_INT(g[0][7], 0);
    {
        int seen[64] = {0};
        int dup = 0;
        for (i = 0; i < 8; i++) {
            for (j = 0; j < 8; j++) {
                int v = g[i][j];
                CHECK(v >= 0 && v < 64);
                if (v >= 0 && v < 64) {
                    if (seen[v]) {
                        dup = 1;
                    }
                    seen[v] = 1;
                }
            }
        }
        CHECK(dup == 0);
    }

    puts("3537. Fill a Special Grid: OK");
    return 0;
}
