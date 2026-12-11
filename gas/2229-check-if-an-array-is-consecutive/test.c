#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

bool isConsecutive(int *nums, int numsSize);

int main(void)
{
    int a1[] = {1, 3, 4, 2};
    CHECK(isConsecutive(a1, 4));

    int a2[] = {1, 3, 4, 2, 2};
    CHECK(!isConsecutive(a2, 5));

    int a3[] = {1};
    CHECK(isConsecutive(a3, 1));

    int a4[] = {1, 2};
    CHECK(isConsecutive(a4, 2));

    int a5[] = {-2, -1, 0, 1};
    CHECK(isConsecutive(a5, 4));

    int a6[] = {-2, 0, 1, 2};
    CHECK(!isConsecutive(a6, 4));

    int a7[] = {4, 5, 6, 7, 8, 9};
    CHECK(isConsecutive(a7, 6));

    puts("2229. Check if an Array Is Consecutive: OK");
    return 0;
}
