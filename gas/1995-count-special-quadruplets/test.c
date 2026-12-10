#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int countQuadruplets(int *nums, int numsSize);

int main(void)
{
    int a1[] = {1, 2, 3, 6};
    CHECK_EQ_INT(countQuadruplets(a1, 4), 1);

    int a2[] = {3, 3, 6, 4, 5};
    CHECK_EQ_INT(countQuadruplets(a2, 5), 0);

    int a3[] = {1, 1, 1, 3, 5};
    CHECK_EQ_INT(countQuadruplets(a3, 5), 4);

    int a4[] = {1, 1, 1, 1};
    CHECK_EQ_INT(countQuadruplets(a4, 4), 0);

    puts("1995. Count Special Quadruplets: OK");
    return 0;
}
