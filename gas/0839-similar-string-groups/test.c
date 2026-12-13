#include "leetcode.h"
#include "test_util.h"

int numSimilarGroups(char **strs, int strsSize);

int main(void)
{
    char *a1[] = {"tars", "rats", "arts", "star"};
    CHECK_EQ_INT(numSimilarGroups(a1, 4), 2);

    char *a2[] = {"omv", "ovm"};
    CHECK_EQ_INT(numSimilarGroups(a2, 2), 1);

    char *a3[] = {"abc", "def", "ghi"};
    CHECK_EQ_INT(numSimilarGroups(a3, 3), 3);

    puts("839. Similar String Groups: OK");
    return 0;
}