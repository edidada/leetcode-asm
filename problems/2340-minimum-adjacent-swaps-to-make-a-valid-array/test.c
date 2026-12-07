#include <stdbool.h>
#include <stdint.h>

#include "test_util.h"

int minimumSwaps(int *nums, int numsSize);

int main(void)
{
    int a1[] = {3, 4, 5, 5, 3, 1};
    CHECK_EQ_INT(minimumSwaps(a1, 6), 6);

    int a2[] = {9};
    CHECK_EQ_INT(minimumSwaps(a2, 1), 0);

    int a3[] = {1, 2, 3};
    CHECK_EQ_INT(minimumSwaps(a3, 3), 0);

    int a4[] = {3, 2, 1};
    CHECK_EQ_INT(minimumSwaps(a4, 3), 3);

    int a5[] = {2, 1};
    CHECK_EQ_INT(minimumSwaps(a5, 2), 1);

    int a6[] = {2, 2, 2};
    CHECK_EQ_INT(minimumSwaps(a6, 3), 0);

    int a7[] = {5, 1, 5, 1};
    CHECK_EQ_INT(minimumSwaps(a7, 4), 2);

    puts("2340. Minimum Adjacent Swaps to Make a Valid Array: OK");
    return 0;
}
