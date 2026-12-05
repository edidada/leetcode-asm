#include "leetcode.h"
#include "test_util.h"

int main(void)
{
    CHECK_EQ_INT(sum(12, 5), 17);
    CHECK_EQ_INT(sum(-10, 4), -6);
    CHECK_EQ_INT(sum(0, 0), 0);
    CHECK_EQ_INT(sum(1000, -1000), 0);
    CHECK_EQ_INT(sum(2147483647, 0), 2147483647);

    puts("2235. Add Two Integers: OK");
    return 0;
}
