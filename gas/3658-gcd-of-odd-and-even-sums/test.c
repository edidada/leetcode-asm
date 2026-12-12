#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int gcdOfOddEvenSums(int n);

int main(void)
{
    CHECK_EQ_INT(gcdOfOddEvenSums(1), 1);
    CHECK_EQ_INT(gcdOfOddEvenSums(2), 2);
    CHECK_EQ_INT(gcdOfOddEvenSums(3), 3);
    CHECK_EQ_INT(gcdOfOddEvenSums(5), 5);
    CHECK_EQ_INT(gcdOfOddEvenSums(10), 10);
    CHECK_EQ_INT(gcdOfOddEvenSums(37), 37);

    puts("3658. GCD of Odd and Even Sums: OK");
    return 0;
}
