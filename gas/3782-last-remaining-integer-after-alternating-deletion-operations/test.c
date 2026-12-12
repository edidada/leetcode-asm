#include "test_util.h"

long long lastInteger(long long n);

int main(void)
{
    CHECK(lastInteger(8LL) == 3LL);
    CHECK(lastInteger(5LL) == 1LL);
    CHECK(lastInteger(1LL) == 1LL);
    CHECK(lastInteger(2LL) == 1LL);
    CHECK(lastInteger(3LL) == 3LL);

    puts("3782. Last Remaining Integer After Alternating Deletion Operations: OK");
    return 0;
}
