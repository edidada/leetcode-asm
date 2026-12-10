#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

bool check(int *nums, int numsSize);

int main(void)
{
    int a1[] = {3, 4, 5, 1, 2};
    CHECK(check(a1, 5));

    int a2[] = {2, 1, 3, 4};
    CHECK(!check(a2, 4));

    int a3[] = {1, 2, 3};
    CHECK(check(a3, 3));

    int a4[] = {1, 1, 1};
    CHECK(check(a4, 3));

    int a5[] = {2, 1};
    CHECK(check(a5, 2));

    int a6[] = {1, 2, 3, 4, 5, 6};
    CHECK(check(a6, 6));

    int a7[] = {6, 5, 4, 3, 2, 1};
    CHECK(!check(a7, 6));

    int a8[] = {1};
    CHECK(check(a8, 1));

    int a9[] = {1, 2, 4, 5, 3};
    CHECK(!check(a9, 5));

    int a10[] = {5, 1, 2, 3, 4};
    CHECK(check(a10, 5));

    puts("1752. Check if Array Is Sorted and Rotated: OK");
    return 0;
}
