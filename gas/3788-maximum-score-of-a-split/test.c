#include <stdbool.h>
#include "test_util.h"

long long maximumScore(int *nums, int numsSize);

int main(void)
{
    int a[] = {10, -1, 3, -4, -5};
    CHECK_EQ_INT(maximumScore(a, 5), 17);
    int b[] = {-7, -5, 3};
    CHECK_EQ_INT(maximumScore(b, 3), -2);
    int c[] = {1, 1};
    CHECK_EQ_INT(maximumScore(c, 2), 0);
    int d[] = {5, 1};
    CHECK_EQ_INT(maximumScore(d, 2), 4);
    int e[] = {-1, -2, -3};
    CHECK_EQ_INT(maximumScore(e, 3), 2);

    puts("3788. Maximum Score of a Split: OK");
    return 0;
}