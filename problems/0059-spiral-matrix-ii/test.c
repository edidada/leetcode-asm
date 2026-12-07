#include "test_util.h"

int *generateMatrix(int n, int *returnSize);

int main(void)
{
    int sz = 0;
    int e1[] = {1, 2, 3, 8, 9, 4, 7, 6, 5};
    int *r = generateMatrix(3, &sz);
    CHECK_EQ_INT(sz, 9);
    CHECK_INT_ARRAY(r, e1, 9);

    int e2[] = {1};
    r = generateMatrix(1, &sz);
    CHECK_EQ_INT(sz, 1);
    CHECK_INT_ARRAY(r, e2, 1);

    int e3[] = {1, 2, 4, 3};
    r = generateMatrix(2, &sz);
    CHECK_EQ_INT(sz, 4);
    CHECK_INT_ARRAY(r, e3, 4);

    int e4[] = {1, 2, 3, 4, 8, 12, 16, 15, 14, 13, 9, 5, 6, 7, 11, 10};
    r = generateMatrix(4, &sz);
    CHECK_EQ_INT(sz, 16);
    CHECK_INT_ARRAY(r, e4, 16);

    puts("59. Spiral Matrix II: OK");
    return 0;
}
