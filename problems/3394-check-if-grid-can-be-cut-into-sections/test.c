#include <stdbool.h>
#include <stdint.h>

#include "test_util.h"

bool checkValidCuts(int n, int **rectangles, int rectanglesSize,
                    int *rectanglesColSize);

int main(void)
{
    int a0[] = {1, 0, 5, 2}, a1[] = {0, 2, 2, 4};
    int a2[] = {3, 2, 5, 3}, a3[] = {0, 4, 4, 5};
    int *g1[] = {a0, a1, a2, a3};
    int c1[] = {4, 4, 4, 4};
    CHECK(checkValidCuts(5, g1, 4, c1));

    int b0[] = {0, 0, 1, 1}, b1[] = {2, 0, 3, 1};
    int b2[] = {0, 2, 1, 3}, b3[] = {2, 2, 3, 3};
    int *g2[] = {b0, b1, b2, b3};
    int c2[] = {4, 4, 4, 4};
    CHECK(!checkValidCuts(4, g2, 4, c2));

    int d0[] = {0, 0, 2, 2}, d1[] = {3, 0, 5, 2}, d2[] = {6, 0, 8, 2};
    int *g3[] = {d0, d1, d2};
    int c3[] = {4, 4, 4};
    CHECK(checkValidCuts(10, g3, 3, c3));

    int e0[] = {0, 0, 2, 2}, e1[] = {3, 0, 5, 2};
    int *g4[] = {e0, e1};
    int c4[] = {4, 4};
    CHECK(!checkValidCuts(6, g4, 2, c4));

    int f0[] = {0, 0, 2, 2}, f1[] = {2, 0, 4, 2}, f2[] = {4, 0, 6, 2};
    int *g5[] = {f0, f1, f2};
    int c5[] = {4, 4, 4};
    CHECK(checkValidCuts(6, g5, 3, c5));

    int h0[] = {0, 0, 5, 7}, h1[] = {6, 0, 8, 2}, h2[] = {0, 8, 2, 9};
    int *g6[] = {h0, h1, h2};
    int c6[] = {4, 4, 4};
    CHECK(!checkValidCuts(10, g6, 3, c6));

    int k0[] = {0, 0, 1, 1}, k1[] = {0, 2, 1, 3}, k2[] = {0, 4, 1, 5};
    int *g7[] = {k0, k1, k2};
    int c7[] = {4, 4, 4};
    CHECK(checkValidCuts(6, g7, 3, c7));

    puts("3394. Check if Grid can be Cut into Sections: OK");
    return 0;
}
