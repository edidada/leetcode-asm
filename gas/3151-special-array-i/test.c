#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

bool isArraySpecial(int *nums, int numsSize);

int main(void)
{
    int a1[] = {1};
    CHECK(isArraySpecial(a1, 1));

    int a2[] = {2, 1, 4};
    CHECK(isArraySpecial(a2, 3));

    int a3[] = {4, 3, 1, 6};
    CHECK(!isArraySpecial(a3, 4));

    int a4[] = {1, 2, 3, 4, 5};
    CHECK(isArraySpecial(a4, 5));

    puts("3151. Special Array I: OK");
    return 0;
}
