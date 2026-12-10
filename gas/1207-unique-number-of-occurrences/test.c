#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

bool uniqueOccurrences(int *arr, int arrSize);

int main(void)
{
    int a1[] = {1, 2, 2, 1, 1, 3};
    CHECK(uniqueOccurrences(a1, 6));

    int a2[] = {1, 2};
    CHECK(!uniqueOccurrences(a2, 2));

    int a3[] = {-3, 0, 1, -3, 1, 1, 1, -3, 10, 0};
    CHECK(uniqueOccurrences(a3, 10));

    int a4[] = {1, 2, 3};
    CHECK(!uniqueOccurrences(a4, 3));

    int a5[] = {3, 5};
    CHECK(!uniqueOccurrences(a5, 2));

    int a6[] = {1, 1, 2, 2};
    CHECK(!uniqueOccurrences(a6, 4));

    int a7[] = {1, 1, 2};
    CHECK(uniqueOccurrences(a7, 3));

    int a8[] = {-1000, 1000, -1000, 1000, 0};
    CHECK(!uniqueOccurrences(a8, 5));

    puts("1207. Unique Number of Occurrences: OK");
    return 0;
}
