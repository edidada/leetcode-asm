#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

bool canSortArray(int *nums, int numsSize);

int main(void)
{
    int a1[] = {8, 4, 2, 30, 15};
    CHECK(canSortArray(a1, 5));

    int a2[] = {3, 16, 8, 4, 2};
    CHECK(!canSortArray(a2, 5));

    int a3[] = {1, 2, 3, 4, 5};
    CHECK(canSortArray(a3, 5));

    int a4[] = {2, 4};
    CHECK(canSortArray(a4, 2));

    puts("3011. Find if Array Can Be Sorted: OK");
    return 0;
}
