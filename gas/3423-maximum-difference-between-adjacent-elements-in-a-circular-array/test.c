#include <stdbool.h>
#include <stdint.h>

#include "test_util.h"

int maxAdjacentDistance(int *nums, int numsSize);

int main(void)
{
    int a1[] = {1, 2, 4};
    CHECK_EQ_INT(maxAdjacentDistance(a1, 3), 3);

    int a2[] = {-5, -10, -5};
    CHECK_EQ_INT(maxAdjacentDistance(a2, 3), 5);

    int a3[] = {1, 1, 1};
    CHECK_EQ_INT(maxAdjacentDistance(a3, 3), 0);

    int a4[] = {0, 10};
    CHECK_EQ_INT(maxAdjacentDistance(a4, 2), 10);

    int a5[] = {-1};
    CHECK_EQ_INT(maxAdjacentDistance(a5, 1), 0);

    puts("3423. Maximum Difference Between Adjacent Elements in a Circular Array: OK");
    return 0;
}
