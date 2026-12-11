#include "test_util.h"

int sumCounts(int *nums, int numsSize);

int main(void)
{
    int a1[] = {1, 2, 1};
    CHECK_EQ_INT(sumCounts(a1, 3), 15);

    int a2[] = {1, 1, 1};
    CHECK_EQ_INT(sumCounts(a2, 3), 6);

    int a3[] = {1, 2, 3};
    CHECK_EQ_INT(sumCounts(a3, 3), 20);

    int a4[] = {7};
    CHECK_EQ_INT(sumCounts(a4, 1), 1);

    puts("2913. Subarrays Distinct Element Sum of Squares I: OK");
    return 0;
}
