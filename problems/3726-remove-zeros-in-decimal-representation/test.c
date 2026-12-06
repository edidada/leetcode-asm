#include "test_util.h"

long long removeZeros(long long n);

int main(void)
{
    CHECK(removeZeros(1020030LL) == 123LL);
    CHECK(removeZeros(1LL) == 1LL);
    CHECK(removeZeros(1000LL) == 1LL);
    CHECK(removeZeros(9876543210LL) == 987654321LL);

    puts("3726. Remove Zeros in Decimal Representation: OK");
    return 0;
}
