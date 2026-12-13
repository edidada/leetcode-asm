#include "leetcode.h"
#include "test_util.h"

static int g_bad;

bool isBadVersion(int version);

int main(void)
{
    g_bad = 4;
    CHECK_EQ_INT(firstBadVersion(5), 4);

    g_bad = 1;
    CHECK_EQ_INT(firstBadVersion(1), 1);

    g_bad = 10;
    CHECK_EQ_INT(firstBadVersion(10), 10);

    g_bad = 1;
    CHECK_EQ_INT(firstBadVersion(100), 1);

    g_bad = 2147483647;
    CHECK_EQ_INT(firstBadVersion(2147483647), 2147483647);

    puts("278. First Bad Version: OK");
    return 0;
}

bool isBadVersion(int version)
{
    return version >= g_bad;
}