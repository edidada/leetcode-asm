#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

bool containsPattern(int *arr, int arrSize, int m, int k);

int main(void)
{
    int a1[] = {1, 2, 4, 4, 4, 4};
    CHECK(containsPattern(a1, 6, 1, 3));

    int a2[] = {1, 2, 1, 2, 1, 1, 1, 3};
    CHECK(containsPattern(a2, 8, 2, 2));

    int a3[] = {1, 2, 1, 2, 1, 3};
    CHECK(!containsPattern(a3, 6, 2, 3));

    int a4[] = {1, 2, 1, 2, 1, 2};
    CHECK(containsPattern(a4, 6, 2, 3));

    int a5[] = {1, 2, 3, 1, 2};
    CHECK(!containsPattern(a5, 5, 2, 2));

    int a6[] = {2, 2};
    CHECK(containsPattern(a6, 2, 2, 1));

    int a7[] = {1, 2, 1, 2, 1, 2, 1, 2};
    CHECK(containsPattern(a7, 8, 2, 4));

    puts("1566. Detect Pattern of Length M Repeated K or More Times: OK");
    return 0;
}
