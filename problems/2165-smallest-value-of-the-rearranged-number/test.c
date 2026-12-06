#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

long long smallestNumber(long long num);

int main(void)
{
    CHECK_EQ_INT(smallestNumber(310), 103);
    CHECK_EQ_INT(smallestNumber(-7605), -7650);
    CHECK_EQ_INT(smallestNumber(0), 0);
    CHECK_EQ_INT(smallestNumber(1), 1);
    CHECK_EQ_INT(smallestNumber(100), 100);
    CHECK_EQ_INT(smallestNumber(846), 468);
    CHECK_EQ_INT(smallestNumber(-100), -100);
    CHECK_EQ_INT(smallestNumber(987654321), 123456789);
    CHECK_EQ_INT(smallestNumber(-987654321), -987654321);
    CHECK_EQ_INT(smallestNumber(1010), 1001);
    CHECK_EQ_INT(smallestNumber(-1010), -1100);
    CHECK_EQ_INT(smallestNumber(1000000000000000LL), 1000000000000000LL);

    puts("2165. Smallest Value of the Rearranged Number: OK");
    return 0;
}
