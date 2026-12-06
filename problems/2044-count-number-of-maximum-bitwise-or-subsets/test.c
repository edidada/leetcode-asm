#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int countMaxOrSubsets(int *nums, int numsSize);

int main(void)
{
    int a1[] = {3, 1};
    CHECK_EQ_INT(countMaxOrSubsets(a1, 2), 2);

    int a2[] = {2, 2, 2};
    CHECK_EQ_INT(countMaxOrSubsets(a2, 3), 7);

    int a3[] = {1};
    CHECK_EQ_INT(countMaxOrSubsets(a3, 1), 1);

    int a4[] = {4, 3, 2};
    CHECK_EQ_INT(countMaxOrSubsets(a4, 3), 2);

    int a5[] = {1, 2};
    CHECK_EQ_INT(countMaxOrSubsets(a5, 2), 1);

    puts("2044. Count Number of Maximum Bitwise-OR Subsets: OK");
    return 0;
}
