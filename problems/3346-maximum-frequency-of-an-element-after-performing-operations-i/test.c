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

    int a3[] = {88, 53};
    CHECK_EQ_INT(maxFrequency(a3, 2, 27, 2), 2);

    int a4[] = {1, 4, 5};
    CHECK_EQ_INT(maxFrequency(a4, 3, 1, 0), 1);

    int a5[] = {1, 4, 5};
    CHECK_EQ_INT(maxFrequency(a5, 3, 0, 2), 1);

    int a6[] = {1, 1, 1, 2, 2};
    CHECK_EQ_INT(maxFrequency(a6, 5, 0, 0), 3);

    puts("3346. Maximum Frequency of an Element After Performing Operations I: OK");
    return 0;
}
