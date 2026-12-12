#include "test_util.h"

int minLengthAfterRemovals(char *s);

int main(void)
{
    char a1[] = "aabbab";
    CHECK_EQ_INT(minLengthAfterRemovals(a1), 0);

    char a2[] = "aaaa";
    CHECK_EQ_INT(minLengthAfterRemovals(a2), 4);

    char a3[] = "aaabb";
    CHECK_EQ_INT(minLengthAfterRemovals(a3), 1);

    char a4[] = "abab";
    CHECK_EQ_INT(minLengthAfterRemovals(a4), 0);

    puts("3746. Minimum String Length After Balanced Removals: OK");
    return 0;
}
