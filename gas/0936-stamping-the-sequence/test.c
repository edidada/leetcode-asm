#include "leetcode.h"
#include "test_util.h"

int *movesToStamp(char *stamp, char *target, int *returnSize);

int main(void)
{
    int rs = 0;
    int *a = movesToStamp("abc", "ababc", &rs);
    int ea[] = {0, 2};
    CHECK_EQ_INT(rs, 2);
    CHECK_INT_ARRAY(a, ea, 2);

    int *b = movesToStamp("abca", "aabcaca", &rs);
    int eb[] = {3, 0, 1};
    CHECK_EQ_INT(rs, 3);
    CHECK_INT_ARRAY(b, eb, 3);

    int *c = movesToStamp("ab", "ba", &rs);
    CHECK_EQ_INT(rs, 0);

    int *d = movesToStamp("ab", "ab", &rs);
    int ed[] = {0};
    CHECK_EQ_INT(rs, 1);
    CHECK_INT_ARRAY(d, ed, 1);

    puts("936. Stamping The Sequence: OK");
    return 0;
}