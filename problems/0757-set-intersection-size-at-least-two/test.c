#include <stdbool.h>
#include "test_util.h"

int intersectionSizeTwo(int **intervals, int intervalsSize, int *intervalsColSize);

int main(void)
{
    int a0[2] = {1, 3};
    int a1[2] = {3, 7};
    int a2[2] = {8, 9};
    int *iv[3] = {a0, a1, a2};
    int cs[3] = {2, 2, 2};
    CHECK_EQ_INT(intersectionSizeTwo(iv, 3, cs), 5);

    int b0[2] = {1, 3};
    int b1[2] = {1, 4};
    int b2[2] = {2, 5};
    int b3[2] = {3, 5};
    int *iv2[4] = {b0, b1, b2, b3};
    int cs2[4] = {2, 2, 2, 2};
    CHECK_EQ_INT(intersectionSizeTwo(iv2, 4, cs2), 3);

    int c0[2] = {1, 2};
    int c1[2] = {1, 2};
    int *iv3[2] = {c0, c1};
    int cs3[2] = {2, 2};
    CHECK_EQ_INT(intersectionSizeTwo(iv3, 2, cs3), 2);

    puts("757. Set Intersection Size At Least Two: OK");
    return 0;
}