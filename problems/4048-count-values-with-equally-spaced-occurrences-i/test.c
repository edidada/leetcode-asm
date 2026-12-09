#include <stdbool.h>
#include "test_util.h"

int countSpecialIntegers(int *nums, int numsSize);

int main(void)
{
    int a[] = {1, 2, 1, 2, 1, 2};
    CHECK_EQ_INT(countSpecialIntegers(a, 6), 2);

    int b[] = {1, 1, 1, 2};
    CHECK_EQ_INT(countSpecialIntegers(b, 4), 1);

    int c[] = {1, 1, 1, 1};
    CHECK_EQ_INT(countSpecialIntegers(c, 4), 0);

    int d[] = {3, 1, 3, 1, 3};
    CHECK_EQ_INT(countSpecialIntegers(d, 5), 1);

    int e[] = {5};
    CHECK_EQ_INT(countSpecialIntegers(e, 1), 0);

    puts("4048. Count Values with Equally Spaced Occurrences I: OK");
    return 0;
}