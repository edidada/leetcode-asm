#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

bool isGood(int *nums, int numsSize);

int main(void)
{
    int a1[] = {2, 1, 3};
    CHECK(!isGood(a1, 3));

    int a2[] = {1, 3, 3, 2};
    CHECK(isGood(a2, 4));

    int a3[] = {1, 1};
    CHECK(isGood(a3, 2));

    int a4[] = {1, 2, 3, 4};
    CHECK(!isGood(a4, 4));

    int a5[] = {2, 1, 2};
    CHECK(isGood(a5, 3));

    int a6[] = {3, 4, 4, 1, 2, 1};
    CHECK(!isGood(a6, 6));

    int a7[] = {5, 1, 2, 3, 4, 5};
    CHECK(isGood(a7, 6));

    int a8[] = {1};
    CHECK(!isGood(a8, 1));

    puts("2784. Check if Array is Good: OK");
    return 0;
}
