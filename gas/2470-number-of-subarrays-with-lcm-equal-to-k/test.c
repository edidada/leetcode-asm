#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int subarrayLCM(int *nums, int numsSize, int k);

int main(void)
{
    int a1[] = {3, 6, 2, 7, 1};
    CHECK_EQ_INT(subarrayLCM(a1, 5, 6), 4);

    int a2[] = {1, 2, 3};
    CHECK_EQ_INT(subarrayLCM(a2, 3, 6), 2);

    int a3[] = {1, 2, 3};
    CHECK_EQ_INT(subarrayLCM(a3, 3, 4), 0);

    int a4[] = {2, 3, 5};
    CHECK_EQ_INT(subarrayLCM(a4, 3, 30), 1);

    int a5[] = {1, 1, 1};
    CHECK_EQ_INT(subarrayLCM(a5, 3, 1), 6);

    int a6[] = {5};
    CHECK_EQ_INT(subarrayLCM(a6, 1, 5), 1);

    int a7[] = {5};
    CHECK_EQ_INT(subarrayLCM(a7, 1, 10), 0);

    int a8[] = {2, 4, 8, 16};
    CHECK_EQ_INT(subarrayLCM(a8, 4, 8), 3);

    puts("2470. Number of Subarrays With LCM Equal to K: OK");
    return 0;
}
