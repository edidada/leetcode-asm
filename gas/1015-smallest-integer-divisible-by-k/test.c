#include "test_util.h"

int smallestRepunitDivByK(int k);

int main(void)
{
    CHECK_EQ_INT(smallestRepunitDivByK(1), 1);
    CHECK_EQ_INT(smallestRepunitDivByK(2), -1);
    CHECK_EQ_INT(smallestRepunitDivByK(3), 3);
    CHECK_EQ_INT(smallestRepunitDivByK(7), 6);
    CHECK_EQ_INT(smallestRepunitDivByK(5), -1);
    CHECK_EQ_INT(smallestRepunitDivByK(11), 2);
    puts("1015. Smallest Integer Divisible by K: OK");
    return 0;
}