#include "test_util.h"

long long countDistinct(long long n);

int main(void)
{
    CHECK_EQ_INT(countDistinct(10), 9);
    CHECK_EQ_INT(countDistinct(3), 3);
    CHECK_EQ_INT(countDistinct(100), 90);
    CHECK_EQ_INT(countDistinct(1000), 819);

    puts("3747. Count Distinct Integers After Removing Zeros: OK");
    return 0;
}
