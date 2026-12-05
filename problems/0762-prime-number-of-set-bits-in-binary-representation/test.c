#include "leetcode.h"
#include "test_util.h"

int main(void)
{
    CHECK_EQ_INT(countPrimeSetBits(6, 10), 4);
    CHECK_EQ_INT(countPrimeSetBits(10, 15), 5);
    CHECK_EQ_INT(countPrimeSetBits(1, 1), 0);
    CHECK_EQ_INT(countPrimeSetBits(2, 3), 1);
    CHECK_EQ_INT(countPrimeSetBits(1, 10), 6);

    puts("762. Prime Number of Set Bits in Binary Representation: OK");
    return 0;
}
