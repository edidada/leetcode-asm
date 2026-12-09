#include <stdbool.h>
#include "test_util.h"

int longestBalanced(char *s);

int main(void)
{
    char a[] = "abbac";
    CHECK_EQ_INT(longestBalanced(a), 4);
    char b[] = "zzabccy";
    CHECK_EQ_INT(longestBalanced(b), 4);
    char c[] = "aba";
    CHECK_EQ_INT(longestBalanced(c), 2);
    char d[] = "aaaa";
    CHECK_EQ_INT(longestBalanced(d), 4);
    char e[] = "ab";
    CHECK_EQ_INT(longestBalanced(e), 2);
    char f[] = "a";
    CHECK_EQ_INT(longestBalanced(f), 1);

    puts("3713. Longest Balanced Substring I: OK");
    return 0;
}
