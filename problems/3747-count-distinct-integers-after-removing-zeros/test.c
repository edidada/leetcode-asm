#include "test_util.h"

long long countDistinctIntegers(long long n);

int main(void)
{
    CHECK(countDistinctIntegers(10LL) == 9LL);
    CHECK(countDistinctIntegers(3LL) == 3LL);
    CHECK(countDistinctIntegers(1LL) == 1LL);

    puts("3747. Count Distinct Integers After Removing Zeros: OK");
    return 0;
}
