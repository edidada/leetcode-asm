#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int minimumOperationsDiv3(int *nums, int numsSize);

int main(void)
{
    int a1[] = {1, 2, 3, 4};
    CHECK_EQ_INT(minimumOperationsDiv3(a1, 4), 3);

    int a2[] = {3, 6, 9};
    CHECK_EQ_INT(minimumOperationsDiv3(a2, 3), 0);

    int a3[] = {1};
    CHECK_EQ_INT(minimumOperationsDiv3(a3, 1), 1);

    puts("3190. Find Minimum Operations to Make All Elements Divisible by Three: OK");
    return 0;
}
