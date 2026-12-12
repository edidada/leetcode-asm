#include <stdbool.h>
#include "test_util.h"

int largestPrime(int n);

int main(void)
{
    CHECK_EQ_INT(largestPrime(20), 17);
    CHECK_EQ_INT(largestPrime(2), 2);
    CHECK_EQ_INT(largestPrime(1), 0);
    CHECK_EQ_INT(largestPrime(5), 5);
    CHECK_EQ_INT(largestPrime(100), 41);
    CHECK_EQ_INT(largestPrime(200), 197);

    puts("3770. Largest Prime from Consecutive Prime Sum: OK");
    return 0;
}