#include <stdbool.h>
#include <stdint.h>

#include "test_util.h"

int maxFrequency(int *nums, int numsSize, int k);

int main(void)
{
    int a1[] = {1, 2, 3, 4, 5, 6};
    CHECK_EQ_INT(maxFrequency(a1, 6, 1), 2);

    int a2[] = {10, 2, 3, 4, 5, 5, 4, 3, 2, 2};
    CHECK_EQ_INT(maxFrequency(a2, 10, 10), 4);

    int a3[] = {1, 1, 2};
    CHECK_EQ_INT(maxFrequency(a3, 3, 1), 3);

    int a4[] = {1, 2, 3};
    CHECK_EQ_INT(maxFrequency(a4, 3, 2), 2);

    int a5[] = {1, 2, 4};
    CHECK_EQ_INT(maxFrequency(a5, 3, 3), 1);

    int a6[] = {3, 3, 1};
    CHECK_EQ_INT(maxFrequency(a6, 3, 3), 3);

    int a7[] = {2, 2, 2, 3};
    CHECK_EQ_INT(maxFrequency(a7, 4, 2), 4);

    int a8[] = {1, 1, 1};
    CHECK_EQ_INT(maxFrequency(a8, 3, 2), 3);

    puts("3434. Maximum Frequency After Subarray Operation: OK");
    return 0;
}
