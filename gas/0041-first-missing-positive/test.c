#include "test_util.h"

int firstMissingPositive(int *nums, int numsSize);

int main(void)
{
    int a1[] = {1, 2, 0};
    CHECK_EQ_INT(firstMissingPositive(a1, 3), 3);

    int a2[] = {3, 4, -1, 1};
    CHECK_EQ_INT(firstMissingPositive(a2, 4), 2);

    int a3[] = {7, 8, 9, 11, 12};
    CHECK_EQ_INT(firstMissingPositive(a3, 5), 1);

    int a4[] = {1};
    CHECK_EQ_INT(firstMissingPositive(a4, 1), 2);

    int a5[] = {2, 1};
    CHECK_EQ_INT(firstMissingPositive(a5, 2), 3);

    puts("41. First Missing Positive: OK");
    return 0;
}
