#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

long long sumOfLargestPrimes(char *s);

int main(void)
{
    CHECK_EQ_INT(sumOfLargestPrimes("1223"), 1469);
    CHECK_EQ_INT(sumOfLargestPrimes("10"), 0);
    CHECK_EQ_INT(sumOfLargestPrimes("7"), 7);
    CHECK_EQ_INT(sumOfLargestPrimes("111"), 11);
    CHECK_EQ_INT(sumOfLargestPrimes("23"), 28);
    CHECK_EQ_INT(sumOfLargestPrimes("129"), 31);
    CHECK_EQ_INT(sumOfLargestPrimes("2"), 2);

    puts("3556. Sum of Largest Prime Substrings: OK");
    return 0;
}
