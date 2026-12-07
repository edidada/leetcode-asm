#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

long long sumDigitDifferences(int *nums, int numsSize);

int main(void)
{
    int a[] = {13, 23, 12};
    CHECK_EQ_INT(sumDigitDifferences(a, 3), 4);

    int b[] = {10, 10, 10, 10};
    CHECK_EQ_INT(sumDigitDifferences(b, 4), 0);

    int c[] = {1, 2, 3};
    CHECK_EQ_INT(sumDigitDifferences(c, 3), 3);

    int d[] = {100, 200, 300};
    CHECK_EQ_INT(sumDigitDifferences(d, 3), 3);

    puts("3153. Sum of Digit Differences of All Pairs: OK");
    return 0;
}
