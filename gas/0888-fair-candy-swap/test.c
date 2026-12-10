#include "test_util.h"

int *fairCandySwap(int *aliceSizes, int aliceSizesSize, int *bobSizes, int bobSizesSize, int *returnSize);

int main(void)
{
    int a1[] = {1, 1};
    int b1[] = {2, 2};
    int size = 0;
    int e1[] = {1, 2};
    int *r = fairCandySwap(a1, 2, b1, 2, &size);
    CHECK_EQ_INT(size, 2);
    CHECK_INT_ARRAY(r, e1, 2);

    int a2[] = {1, 2};
    int b2[] = {2, 3};
    int e2[] = {1, 2};
    r = fairCandySwap(a2, 2, b2, 2, &size);
    CHECK_INT_ARRAY(r, e2, 2);

    int a3[] = {2};
    int b3[] = {1, 3};
    int e3[] = {2, 3};
    r = fairCandySwap(a3, 1, b3, 2, &size);
    CHECK_INT_ARRAY(r, e3, 2);

    puts("888. Fair Candy Swap: OK");
    return 0;
}
