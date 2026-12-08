#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

long long maxScore(int n, int **edges, int edgesSize, int *edgesColSize);

int main(void)
{
    int e0[] = {0, 1};
    int e1[] = {1, 2};
    int e2[] = {2, 3};
    int *g1[] = {e0, e1, e2};
    int c1[] = {2, 2, 2};
    CHECK_EQ_INT(maxScore(4, g1, 3, c1), 23);

    int f0[] = {0, 3};
    int f1[] = {4, 5};
    int f2[] = {2, 0};
    int f3[] = {1, 3};
    int f4[] = {2, 4};
    int f5[] = {1, 5};
    int *g2[] = {f0, f1, f2, f3, f4, f5};
    int c2[] = {2, 2, 2, 2, 2, 2};
    CHECK_EQ_INT(maxScore(6, g2, 6, c2), 82);

    int h0[] = {0, 1};
    int *g3[] = {h0};
    int c3[] = {2};
    CHECK_EQ_INT(maxScore(2, g3, 1, c3), 2);

    int i0[] = {0, 1};
    int i1[] = {1, 2};
    int i2[] = {2, 3};
    int i3[] = {3, 4};
    int *g4[] = {i0, i1, i2, i3};
    int c4[] = {2, 2, 2, 2};
    CHECK_EQ_INT(maxScore(5, g4, 4, c4), 46);

    int j0[] = {0, 1};
    int j1[] = {1, 2};
    int j2[] = {2, 0};
    int *g5[] = {j0, j1, j2};
    int c5[] = {2, 2, 2};
    CHECK_EQ_INT(maxScore(3, g5, 3, c5), 11);

    puts("3547. Maximum Sum of Edge Values in a Graph: OK");
    return 0;
}
