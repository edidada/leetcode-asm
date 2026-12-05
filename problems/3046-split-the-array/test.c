#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

bool isPossibleToSplit(int *nums, int numsSize);

int main(void)
{
    int a1[] = {1, 1, 2, 2, 3, 3};
    CHECK(isPossibleToSplit(a1, 6));

    int a2[] = {1, 1, 1, 2, 2, 2};
    CHECK(!isPossibleToSplit(a2, 6));

    int a3[] = {1, 1, 2, 3};
    CHECK(isPossibleToSplit(a3, 4));

    int a4[] = {1, 1, 1};
    CHECK(!isPossibleToSplit(a4, 3));

    int a5[] = {1, 1, 1, 2};
    CHECK(!isPossibleToSplit(a5, 4));

    int a6[] = {7, 7};
    CHECK(isPossibleToSplit(a6, 2));

    puts("3046. Split the Array: OK");
    return 0;
}
