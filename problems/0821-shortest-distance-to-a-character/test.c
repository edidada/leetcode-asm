#include "leetcode.h"
#include "test_util.h"

static void check_case(char *s, char c, int *expected, int n)
{
    int rs = -1;
    int *r = shortestToChar(s, c, &rs);
    CHECK_EQ_INT(rs, n);
    CHECK_INT_ARRAY(r, expected, n);
}

int main(void)
{
    char a[] = "loveleetcode";
    int e1[] = {3, 2, 1, 0, 1, 0, 0, 1, 2, 2, 1, 0};
    check_case(a, 'e', e1, 12);

    char b[] = "aaab";
    int e2[] = {0, 0, 0, 1};
    check_case(b, 'b', e2, 4);

    char c[] = "aaba";
    int e3[] = {1, 0, 0, 1};
    check_case(c, 'b', e3, 4);

    char d[] = "a";
    int e4[] = {0};
    check_case(d, 'a', e4, 1);

    puts("821. Shortest Distance to a Character: OK");
    return 0;
}
