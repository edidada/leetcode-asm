#include "test_util.h"

int countPrimes(int n);

int main(void)
{
    CHECK_EQ_INT(countPrimes(10), 4);
    CHECK_EQ_INT(countPrimes(0), 0);
    CHECK_EQ_INT(countPrimes(1), 0);
    CHECK_EQ_INT(countPrimes(2), 0);
    CHECK_EQ_INT(countPrimes(3), 1);
    CHECK_EQ_INT(countPrimes(100), 25);
    CHECK_EQ_INT(countPrimes(1000), 168);

    puts("204. Count Primes: OK");
    return 0;
}
