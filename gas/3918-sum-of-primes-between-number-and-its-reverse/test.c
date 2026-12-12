#include <stdbool.h>
#include "test_util.h"

int sumOfPrimesInRange(int n);

int main(void)
{
    CHECK_EQ_INT(sumOfPrimesInRange(13), 132);
    CHECK_EQ_INT(sumOfPrimesInRange(2), 2);
    CHECK_EQ_INT(sumOfPrimesInRange(10), 17);
    CHECK_EQ_INT(sumOfPrimesInRange(1), 0);
    CHECK_EQ_INT(sumOfPrimesInRange(7), 7);

    puts("3918. Sum of Primes Between Number and Its Reverse: OK");
    return 0;
}