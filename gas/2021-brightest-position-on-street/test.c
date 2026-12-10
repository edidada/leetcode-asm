#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int brightestPosition(int **lights, int lightsSize, int *lightsColSize);

int main(void)
{
    int a1[] = {-3, 2}, a2[] = {1, 2}, a3[] = {3, 3};
    int *l1[] = {a1, a2, a3};
    int c1[] = {2, 2, 2};
    CHECK_EQ_INT(brightestPosition(l1, 3, c1), -1);

    int b1[] = {1, 0}, b2[] = {0, 1};
    int *l2[] = {b1, b2};
    int c2[] = {2, 2};
    CHECK_EQ_INT(brightestPosition(l2, 2, c2), 1);

    int d1[] = {1, 2};
    int *l3[] = {d1};
    int c3[] = {2};
    CHECK_EQ_INT(brightestPosition(l3, 1, c3), -1);

    int e1[] = {-2, 1}, e2[] = {2, 1};
    int *l4[] = {e1, e2};
    int c4[] = {2, 2};
    CHECK_EQ_INT(brightestPosition(l4, 2, c4), -3);

    int f1[] = {-2, 1}, f2[] = {2, 1}, f3[] = {0, 1};
    int *l5[] = {f1, f2, f3};
    int c5[] = {2, 2, 2};
    CHECK_EQ_INT(brightestPosition(l5, 3, c5), -1);

    puts("2021. Brightest Position on Street: OK");
    return 0;
}
