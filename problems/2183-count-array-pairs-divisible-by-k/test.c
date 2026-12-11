#include "test_util.h"

long long countPairs(int *nums, int numsSize, int k);

int main(void)
{
    int a[] = {1, 2, 3, 4, 5};
    CHECK_EQ_INT(countPairs(a, 5, 2), 7);
    int b[] = {1, 2, 3, 4};
    CHECK_EQ_INT(countPairs(b, 4, 5), 0);
    int c[] = {4, 4, 4};
    CHECK_EQ_INT(countPairs(c, 3, 4), 3);
    puts("2183. Count Array Pairs Divisible by K: OK");
    return 0;
}
