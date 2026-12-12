#include <stdbool.h>
#include <stdint.h>

#include "test_util.h"

int minMaxWeight(int n, int **edges, int edgesSize, int *edgesColSize,
                 int threshold);

int main(void)
{
    int a0[] = {1, 0, 1}, a1[] = {2, 0, 2}, a2[] = {3, 0, 1};
    int a3[] = {4, 3, 1}, a4[] = {2, 1, 1};
    int *g1[] = {a0, a1, a2, a3, a4};
    int c1[] = {3, 3, 3, 3, 3};
    CHECK_EQ_INT(minMaxWeight(5, g1, 5, c1, 2), 1);

    int b0[] = {0, 1, 1}, b1[] = {0, 2, 2}, b2[] = {0, 3, 1};
    int b3[] = {0, 4, 1}, b4[] = {1, 2, 1}, b5[] = {1, 4, 1};
    int *g2[] = {b0, b1, b2, b3, b4, b5};
    int c2[] = {3, 3, 3, 3, 3, 3};
    CHECK_EQ_INT(minMaxWeight(5, g2, 6, c2, 1), -1);

    int d0[] = {1, 2, 1}, d1[] = {1, 3, 3}, d2[] = {1, 4, 5};
    int d3[] = {2, 3, 2}, d4[] = {3, 4, 2}, d5[] = {4, 0, 1};
    int *g3[] = {d0, d1, d2, d3, d4, d5};
    int c3[] = {3, 3, 3, 3, 3, 3};
    CHECK_EQ_INT(minMaxWeight(5, g3, 6, c3, 1), 2);

    int e0[] = {1, 2, 1}, e1[] = {1, 3, 3}, e2[] = {1, 4, 5};
    int e3[] = {2, 3, 2}, e4[] = {4, 0, 1};
    int *g4[] = {e0, e1, e2, e3, e4};
    int c4[] = {3, 3, 3, 3, 3};
    CHECK_EQ_INT(minMaxWeight(5, g4, 5, c4, 1), -1);

    int f0[] = {1, 0, 5};
    int *g5[] = {f0};
    int c5[] = {3};
    CHECK_EQ_INT(minMaxWeight(2, g5, 1, c5, 1), 5);

    int h0[] = {1, 0, 1}, h1[] = {2, 1, 1};
    int *g6[] = {h0, h1};
    int c6[] = {3, 3};
    CHECK_EQ_INT(minMaxWeight(3, g6, 2, c6, 1), 1);

    int k0[] = {0, 1, 1}, k1[] = {2, 1, 1};
    int *g7[] = {k0, k1};
    int c7[] = {3, 3};
    CHECK_EQ_INT(minMaxWeight(3, g7, 2, c7, 1), -1);

    puts("3419. Minimize the Maximum Edge Weight of Graph: OK");
    return 0;
}
