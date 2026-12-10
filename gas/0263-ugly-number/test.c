#include "leetcode.h"
#include "test_util.h"

int main(void)
{
    CHECK(isUgly(6));
    CHECK(isUgly(1));
    CHECK(!isUgly(14));
    CHECK(isUgly(8));
    CHECK(!isUgly(0));
    CHECK(!isUgly(-6));
    CHECK(isUgly(30));

    puts("263. Ugly Number: OK");
    return 0;
}
