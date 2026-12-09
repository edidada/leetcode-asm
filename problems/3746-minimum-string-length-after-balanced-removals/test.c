#include <stdbool.h>
#include "test_util.h"

int minLengthAfterRemovals(char *s);

int main(void)
{
    char a[] = "aabbab";
    CHECK_EQ_INT(minLengthAfterRemovals(a), 0);
    char b[] = "aaaa";
    CHECK_EQ_INT(minLengthAfterRemovals(b), 4);
    char c[] = "aaabb";
    CHECK_EQ_INT(minLengthAfterRemovals(c), 1);
    char d[] = "ab";
    CHECK_EQ_INT(minLengthAfterRemovals(d), 0);
    char e[] = "abab";
    CHECK_EQ_INT(minLengthAfterRemovals(e), 0);
    char f[] = "b";
    CHECK_EQ_INT(minLengthAfterRemovals(f), 1);

    puts("3746. Minimum String Length After Balanced Removals: OK");
    return 0;
}
