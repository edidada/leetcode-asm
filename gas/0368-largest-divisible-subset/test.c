#include "test_util.h"

int *largestDivisibleSubset(int *nums, int numsSize, int *returnSize);

int main(void)
{
    {
        int a[] = {1, 2, 3};
        int n = 0;
        int *r = largestDivisibleSubset(a, 3, &n);
        CHECK_EQ_INT(n, 2);
    }
    {
        int a[] = {1, 2, 4, 8};
        int n = 0;
        int *r = largestDivisibleSubset(a, 4, &n);
        CHECK_EQ_INT(n, 4);
    }
    puts("368. Largest Divisible Subset: OK");
    return 0;
}