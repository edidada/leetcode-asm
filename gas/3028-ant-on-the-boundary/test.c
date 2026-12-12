#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int returnToBoundaryCount(int *nums, int numsSize);

int main(void)
{
    int a1[] = {2, 3, -5};
    CHECK_EQ_INT(returnToBoundaryCount(a1, 3), 1);

    int a2[] = {3, 2, -5, 1};
    CHECK_EQ_INT(returnToBoundaryCount(a2, 4), 1);

    int a3[] = {1, 2, 3, 4};
    CHECK_EQ_INT(returnToBoundaryCount(a3, 4), 0);

    int a4[] = {1, -1, 1, -1};
    CHECK_EQ_INT(returnToBoundaryCount(a4, 4), 2);

    int a5[] = {5};
    CHECK_EQ_INT(returnToBoundaryCount(a5, 1), 0);

    int a6[] = {1, -2, 1};
    CHECK_EQ_INT(returnToBoundaryCount(a6, 3), 1);

    puts("3028. Ant on the Boundary: OK");
    return 0;
}
