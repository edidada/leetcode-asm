#include <stdbool.h>
#include "test_util.h"

long long gcdSum(int *nums, int numsSize);

int main(void)
{
    int a[] = {3, 5};
    CHECK_EQ_INT(gcdSum(a, 2), 1);
    int b[] = {2, 4, 6};
    CHECK_EQ_INT(gcdSum(b, 3), 2);
    int c[] = {4, 4, 8, 2};
    CHECK_EQ_INT(gcdSum(c, 4), 6);
    int d[] = {1};
    CHECK_EQ_INT(gcdSum(d, 1), 0);
    int e[] = {6, 10, 15};
    CHECK_EQ_INT(gcdSum(e, 3), 3);

    puts("3867. Sum of GCD of Formed Pairs: OK");
    return 0;
}