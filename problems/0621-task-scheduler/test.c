#include "leetcode.h"
#include "test_util.h"

int main(void)
{
    char a[] = "AAABBB";
    CHECK_EQ_INT(leastInterval(a, 6, 2), 8);
    CHECK_EQ_INT(leastInterval(a, 6, 0), 6);

    char b[] = "AAAAAABCDEFG";
    CHECK_EQ_INT(leastInterval(b, 12, 2), 16);

    char c[] = "A";
    CHECK_EQ_INT(leastInterval(c, 1, 2), 1);

    char d[] = "AAABBBCCC";
    CHECK_EQ_INT(leastInterval(d, 9, 1), 9);

    puts("621. Task Scheduler: OK");
    return 0;
}
