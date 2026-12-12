#include <stdbool.h>
#include "test_util.h"

int countSpecialIntegers(int *nums, int numsSize);

int main(void)
{
    int a[] = {1, 2, 2, 1};
    CHECK_EQ_INT(countSpecialIntegers(a, 4), 1);
    int b[] = {3, 3, 1, 2, 2, 1};
    CHECK_EQ_INT(countSpecialIntegers(b, 6), 2);
    int c[] = {5, 5, 5};
    CHECK_EQ_INT(countSpecialIntegers(c, 3), 1);
    int d[] = {1, 1, 2, 2, 1};
    CHECK_EQ_INT(countSpecialIntegers(d, 5), 1);

    puts("4038. Count Integers Appearing in a Single Block: OK");
    return 0;
}