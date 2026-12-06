#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int maxTotalFruits(int **fruits, int fruitsSize, int *fruitsColSize,
                   int startPos, int k);

int main(void)
{
    int f1r0[] = {2, 8};
    int f1r1[] = {6, 3};
    int f1r2[] = {8, 6};
    int *f1[] = {f1r0, f1r1, f1r2};
    int c1[] = {2, 2, 2};
    CHECK_EQ_INT(maxTotalFruits(f1, 3, c1, 5, 4), 9);

    int f2r0[] = {0, 9};
    int f2r1[] = {4, 1};
    int f2r2[] = {5, 7};
    int f2r3[] = {6, 2};
    int f2r4[] = {7, 4};
    int f2r5[] = {10, 9};
    int *f2[] = {f2r0, f2r1, f2r2, f2r3, f2r4, f2r5};
    int c2[] = {2, 2, 2, 2, 2, 2};
    CHECK_EQ_INT(maxTotalFruits(f2, 6, c2, 5, 4), 14);

    int f3r0[] = {0, 3};
    int f3r1[] = {6, 4};
    int f3r2[] = {8, 5};
    int *f3[] = {f3r0, f3r1, f3r2};
    int c3[] = {2, 2, 2};
    CHECK_EQ_INT(maxTotalFruits(f3, 3, c3, 3, 2), 0);

    int f4r0[] = {5, 10};
    int *f4[] = {f4r0};
    int c4[] = {2};
    CHECK_EQ_INT(maxTotalFruits(f4, 1, c4, 5, 0), 10);

    puts("2106. Maximum Fruits Harvested After at Most K Steps: OK");
    return 0;
}
