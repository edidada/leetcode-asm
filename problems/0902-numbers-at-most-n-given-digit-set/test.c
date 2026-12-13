#include "leetcode.h"
#include "test_util.h"

int atMostNGivenDigitSet(char **digits, int digitsSize, int n);

int main(void)
{
    char *d1[] = {"1", "3", "5", "7"};
    CHECK_EQ_INT(atMostNGivenDigitSet(d1, 4, 100), 20);

    char *d2[] = {"1", "4", "9"};
    CHECK_EQ_INT(atMostNGivenDigitSet(d2, 3, 1000000000), 29523);

    char *d3[] = {"7"};
    CHECK_EQ_INT(atMostNGivenDigitSet(d3, 1, 8), 1);

    char *d4[] = {"1"};
    CHECK_EQ_INT(atMostNGivenDigitSet(d4, 1, 1), 1);

    puts("902. Numbers At Most N Given Digit Set: OK");
    return 0;
}