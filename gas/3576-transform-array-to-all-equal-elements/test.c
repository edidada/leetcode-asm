#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

bool canMakeEqual(int *nums, int numsSize, int k);

int main(void)
{
    int a1[] = {1, -1, 1, -1, 1};
    CHECK(canMakeEqual(a1, 5, 3));

    int a2[] = {-1, -1, -1, 1, 1, 1};
    CHECK(!canMakeEqual(a2, 6, 5));

    int a3[] = {1, 1, 1};
    CHECK(canMakeEqual(a3, 3, 1));

    int a4[] = {-1};
    CHECK(canMakeEqual(a4, 1, 1));

    int a5[] = {1, -1};
    CHECK(!canMakeEqual(a5, 2, 1));

    int a6[] = {1, 1};
    CHECK(canMakeEqual(a6, 2, 1));

    int a7[] = {1, -1, 1};
    CHECK(!canMakeEqual(a7, 3, 1));
    CHECK(canMakeEqual(a7, 3, 2));

    puts("3576. Transform Array to All Equal Elements: OK");
    return 0;
}
