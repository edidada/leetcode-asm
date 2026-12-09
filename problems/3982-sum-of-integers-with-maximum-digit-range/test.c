#include <stdbool.h>
#include "test_util.h"

int maxDigitRange(int *nums, int numsSize);

int main(void)
{
    int a[] = {5724, 111, 350};
    CHECK_EQ_INT(maxDigitRange(a, 3), 6074);
    int b[] = {12};
    CHECK_EQ_INT(maxDigitRange(b, 1), 12);
    int c[] = {100, 9};
    CHECK_EQ_INT(maxDigitRange(c, 2), 100);
    int d[] = {99, 90};
    CHECK_EQ_INT(maxDigitRange(d, 2), 90);

    puts("3982. Sum of Integers with Maximum Digit Range: OK");
    return 0;
}