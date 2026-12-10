#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

bool findRotation(int **mat, int matSize, int *matColSize,
                  int **target, int targetSize, int *targetColSize);

int main(void)
{
    int r1[] = {0, 1};
    int r2[] = {1, 0};
    int *m1[] = {r1, r2};
    int c1[] = {0, 1};
    int c2[] = {1, 0};
    int *t1[] = {c1, c2};
    int col[] = {2, 2};
    CHECK(findRotation(m1, 2, col, t1, 2, col));

    int r3[] = {0, 1};
    int r4[] = {1, 1};
    int *m2[] = {r3, r4};
    int c3[] = {1, 0};
    int c4[] = {0, 1};
    int *t2[] = {c3, c4};
    CHECK(!findRotation(m2, 2, col, t2, 2, col));

    int a1[] = {1, 2, 3};
    int a2[] = {4, 5, 6};
    int a3[] = {7, 8, 9};
    int *m3[] = {a1, a2, a3};
    int b1[] = {7, 4, 1};
    int b2[] = {8, 5, 2};
    int b3[] = {9, 6, 3};
    int *t3[] = {b1, b2, b3};
    int col3[] = {3, 3, 3};
    CHECK(findRotation(m3, 3, col3, t3, 3, col3));

    int *m4[] = {a1, a2, a3};
    int *t4[] = {a1, a2, a3};
    CHECK(findRotation(m4, 3, col3, t4, 3, col3));

    int one[] = {1};
    int *m5[] = {one};
    int *t5[] = {one};
    int col1[] = {1};
    CHECK(findRotation(m5, 1, col1, t5, 1, col1));

    puts("1886. Determine Whether Matrix Can Be Rotated: OK");
    return 0;
}
