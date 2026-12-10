#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int maxFrequency(int *nums, int numsSize, int k);

int main(void)
{
    int a1[] = {1, 2, 4};
    CHECK_EQ_INT(maxFrequency(a1, 3, 5), 3);

    int a2[] = {1, 4, 8, 13};
    CHECK_EQ_INT(maxFrequency(a2, 4, 5), 2);

    int a3[] = {3, 9, 6};
    CHECK_EQ_INT(maxFrequency(a3, 3, 2), 1);

    int a4[] = {1};
    CHECK_EQ_INT(maxFrequency(a4, 1, 0), 1);

    int a5[] = {5, 5, 5};
    CHECK_EQ_INT(maxFrequency(a5, 3, 0), 3);

    puts("1838. Frequency of the Most Frequent Element: OK");
    return 0;
}
