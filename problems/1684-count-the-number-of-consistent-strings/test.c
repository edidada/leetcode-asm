#include "leetcode.h"
#include "test_util.h"

int main(void)
{
    char allowed1[] = "ab";
    char *w1[] = {"ad", "bd", "aaab", "baa", "badab"};
    CHECK_EQ_INT(countConsistentStrings(allowed1, w1, 5), 2);

    char allowed2[] = "abc";
    char *w2[] = {"a", "b", "c", "ab", "ac", "bc", "abc"};
    CHECK_EQ_INT(countConsistentStrings(allowed2, w2, 7), 7);

    char allowed3[] = "cad";
    char *w3[] = {"a", "b", "c", "d"};
    CHECK_EQ_INT(countConsistentStrings(allowed3, w3, 4), 3);

    char allowed4[] = "z";
    char *w4[] = {"z", "zz", "az"};
    CHECK_EQ_INT(countConsistentStrings(allowed4, w4, 3), 2);

    puts("1684. Count the Number of Consistent Strings: OK");
    return 0;
}
