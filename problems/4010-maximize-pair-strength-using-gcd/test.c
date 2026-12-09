#include <stdbool.h>
#include "test_util.h"

long long maxPairStrength(int *nums, int numsSize);

int main(void)
{
    int a[] = {2, 3, 5};
    CHECK_EQ_INT(maxPairStrength(a, 3), 15);
    int b[] = {4, 6, 8};
    CHECK_EQ_INT(maxPairStrength(b, 3), 12);
    int c[] = {3, 3};
    CHECK_EQ_INT(maxPairStrength(c, 2), 1);
    int d[] = {10, 20};
    CHECK_EQ_INT(maxPairStrength(d, 2), 2);

    puts("4010. Maximize Pair Strength Using GCD: OK");
    return 0;
}