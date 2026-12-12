#include <stdbool.h>
#include "test_util.h"

int countDigitOccurrences(int *nums, int numsSize, int digit);

int main(void)
{
    int a[] = {12, 54, 32, 22};
    CHECK_EQ_INT(countDigitOccurrences(a, 4, 2), 4);
    int b[] = {1, 34, 7};
    CHECK_EQ_INT(countDigitOccurrences(b, 3, 9), 0);
    int c[] = {0};
    CHECK_EQ_INT(countDigitOccurrences(c, 1, 0), 1);
    int d[] = {100, 10};
    CHECK_EQ_INT(countDigitOccurrences(d, 2, 0), 3);
    int e[] = {111, 11};
    CHECK_EQ_INT(countDigitOccurrences(e, 2, 1), 5);

    puts("3895. Count Digit Appearances: OK");
    return 0;
}