#include "leetcode.h"
#include "test_util.h"

int main(void)
{
    int n = 0;
    char **r = readBinaryWatch(0, &n);
    CHECK_EQ_INT(n, 1);
    CHECK_STR_EQ(r[0], "0:00");

    r = readBinaryWatch(1, &n);
    CHECK_EQ_INT(n, 10);
    CHECK_STR_EQ(r[0], "0:01");
    CHECK_STR_EQ(r[5], "0:32");
    CHECK_STR_EQ(r[6], "1:00");
    CHECK_STR_EQ(r[9], "8:00");

    r = readBinaryWatch(9, &n);
    CHECK_EQ_INT(n, 0);

    puts("401. Binary Watch: OK");
    return 0;
}