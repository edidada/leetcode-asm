#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int maximumGain(char *s, int x, int y);

int main(void)
{
    CHECK_EQ_INT(maximumGain("cdbcbbaaabab", 4, 5), 19);
    CHECK_EQ_INT(maximumGain("aabbaaxybbaabb", 5, 4), 20);
    CHECK_EQ_INT(maximumGain("ab", 1, 2), 1);
    CHECK_EQ_INT(maximumGain("ba", 1, 2), 2);
    CHECK_EQ_INT(maximumGain("abba", 10, 1), 11);
    CHECK_EQ_INT(maximumGain("aaaa", 3, 4), 0);

    puts("1717. Maximum Score From Removing Substrings: OK");
    return 0;
}
