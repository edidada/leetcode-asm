#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

bool canArrange(int *arr, int arrSize, int k);

int main(void)
{
    int a1[] = {1, 2, 3, 4, 5, 10, 6, 7, 8, 9};
    CHECK(canArrange(a1, 10, 5));

    int a2[] = {1, 2, 3, 4, 5, 6};
    CHECK(canArrange(a2, 6, 7));

    int a3[] = {1, 2, 3, 4, 5, 6};
    CHECK(!canArrange(a3, 6, 10));

    int a4[] = {-10, 10};
    CHECK(canArrange(a4, 2, 2));

    int a5[] = {-1, 1, -2, 2, -3, 3, -4, 4};
    CHECK(canArrange(a5, 8, 3));

    int a6[] = {0, 0};
    CHECK(canArrange(a6, 2, 1));

    int a7[] = {1, 0, 0, 0};
    CHECK(!canArrange(a7, 4, 2));

    puts("1497. Check If Array Pairs Are Divisible by k: OK");
    return 0;
}
