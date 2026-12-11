#include <stdbool.h>
#include <stdint.h>

#include "test_util.h"

int minimizeMax(int *nums, int numsSize, int p);

int main(void)
{
    int a1[] = {10, 1, 2, 7, 1, 3};
    CHECK_EQ_INT(minimizeMax(a1, 6, 2), 1);
    CHECK_EQ_INT(minimizeMax(a1, 6, 1), 0);
    CHECK_EQ_INT(minimizeMax(a1, 6, 0), 0);

    int a2[] = {4, 2, 1, 2};
    CHECK_EQ_INT(minimizeMax(a2, 4, 2), 2);

    int a3[] = {1, 1, 1};
    CHECK_EQ_INT(minimizeMax(a3, 3, 1), 0);

    int a4[] = {3, 6, 2, 8};
    CHECK_EQ_INT(minimizeMax(a4, 4, 2), 2);
    CHECK_EQ_INT(minimizeMax(a4, 4, 1), 1);

    puts("2616. Minimize the Maximum Difference of Pairs: OK");
    return 0;
}
