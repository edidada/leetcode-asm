#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

bool isTrionic(int *nums, int numsSize);

int main(void)
{
    int a1[] = {1, 3, 5, 4, 2, 6};
    CHECK(isTrionic(a1, 6));

    int a2[] = {2, 1, 3};
    CHECK(!isTrionic(a2, 3));

    int a3[] = {1, 2, 3};
    CHECK(!isTrionic(a3, 3));

    int a4[] = {3, 2, 1};
    CHECK(!isTrionic(a4, 3));

    int a5[] = {1, 2, 1, 2};
    CHECK(isTrionic(a5, 4));

    int a6[] = {1, 2, 1};
    CHECK(!isTrionic(a6, 3));

    int a7[] = {1, 2, 1, 2, 1};
    CHECK(!isTrionic(a7, 5));

    int a8[] = {-1, 0, -2, -1};
    CHECK(isTrionic(a8, 4));

    puts("3637. Trionic Array I: OK");
    return 0;
}
