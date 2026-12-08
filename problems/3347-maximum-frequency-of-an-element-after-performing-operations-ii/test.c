#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int maxFrequency(int *nums, int numsSize, int k, int numOperations);

int main(void)
{
    int a1[] = {1, 4, 5};
    CHECK_EQ_INT(maxFrequency(a1, 3, 1, 2), 2);

    int a2[] = {5, 11, 20, 20};
    CHECK_EQ_INT(maxFrequency(a2, 4, 5, 1), 2);

    int a3[] = {53, 88};
    CHECK_EQ_INT(maxFrequency(a3, 2, 27, 2), 2);

    int a4[] = {1, 4, 5};
    CHECK_EQ_INT(maxFrequency(a4, 3, 1, 0), 1);

    int a5[] = {1000000000, 1};
    CHECK_EQ_INT(maxFrequency(a5, 2, 999999999, 2), 2);

    int a6[] = {1000000000, 1000000000, 1000000000};
    CHECK_EQ_INT(maxFrequency(a6, 3, 1000000000, 0), 3);

    puts("3347. Maximum Frequency of an Element After Performing Operations II: OK");
    return 0;
}
