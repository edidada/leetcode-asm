#include <stdbool.h>

#include "test_util.h"

bool hasTrailingZeros(int *nums, int numsSize);

int main(void)
{
    int a1[] = {1, 2, 3, 4, 5};
    CHECK(hasTrailingZeros(a1, 5) == true);

    int a2[] = {2, 4, 8, 16};
    CHECK(hasTrailingZeros(a2, 4) == true);

    int a3[] = {1, 3, 5};
    CHECK(hasTrailingZeros(a3, 3) == false);

    int a4[] = {1, 2};
    CHECK(hasTrailingZeros(a4, 2) == false);

    int a5[] = {2, 4};
    CHECK(hasTrailingZeros(a5, 2) == true);

    puts("2980. Check if Bitwise OR Has Trailing Zeros: OK");
    return 0;
}
