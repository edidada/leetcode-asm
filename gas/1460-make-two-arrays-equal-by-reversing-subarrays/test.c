#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

bool canBeEqual(int *target, int targetSize, int *arr, int arrSize);

int main(void)
{
    int t1[] = {1, 2, 3, 4};
    int a1[] = {2, 4, 1, 3};
    CHECK(canBeEqual(t1, 4, a1, 4) == true);

    int t2[] = {7};
    int a2[] = {7};
    CHECK(canBeEqual(t2, 1, a2, 1) == true);

    int t3[] = {3, 7, 9};
    int a3[] = {3, 7, 11};
    CHECK(canBeEqual(t3, 3, a3, 3) == false);

    int t4[] = {1, 1, 2};
    int a4[] = {1, 2, 1};
    CHECK(canBeEqual(t4, 3, a4, 3) == true);

    int t5[] = {1, 2, 2, 3};
    int a5[] = {1, 1, 2, 3};
    CHECK(canBeEqual(t5, 4, a5, 4) == false);

    int t6[] = {1000, 1, 1000};
    int a6[] = {1000, 1000, 1};
    CHECK(canBeEqual(t6, 3, a6, 3) == true);

    puts("1460. Make Two Arrays Equal by Reversing Subarrays: OK");
    return 0;
}
