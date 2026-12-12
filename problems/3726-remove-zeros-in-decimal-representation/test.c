#include "test_util.h"

long long removeZeros(long long n);

int main(void)
{
    CHECK_EQ_INT(removeZeros(1020030), 123);
    CHECK_EQ_INT(removeZeros(1), 1);
    CHECK_EQ_INT(removeZeros(1000200), 12);
    CHECK_EQ_INT(removeZeros(1000000000000000LL), 1);

    puts("3726. Remove Zeros in Decimal Representation: OK");
    return 0;
}
