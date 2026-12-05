#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int maxFrequencyElements(int *nums, int numsSize);

int main(void)
{
    int a1[] = {1, 2, 2, 3, 1, 4};
    CHECK_EQ_INT(maxFrequencyElements(a1, 6), 4);

    int a2[] = {1, 2, 3, 4, 5};
    CHECK_EQ_INT(maxFrequencyElements(a2, 5), 5);

    int a3[] = {1, 1, 1};
    CHECK_EQ_INT(maxFrequencyElements(a3, 3), 3);

    int a4[] = {2, 2, 3, 3};
    CHECK_EQ_INT(maxFrequencyElements(a4, 4), 4);

    int a5[] = {7};
    CHECK_EQ_INT(maxFrequencyElements(a5, 1), 1);

    int a6[] = {1, 1, 2, 2, 3, 3, 4};
    CHECK_EQ_INT(maxFrequencyElements(a6, 7), 6);

    puts("3005. Count Elements With Maximum Frequency: OK");
    return 0;
}
