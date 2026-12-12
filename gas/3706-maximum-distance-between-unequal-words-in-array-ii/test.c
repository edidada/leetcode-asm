#include "test_util.h"

int maxDistanceBetweenUnequalWords(char **words, int n);

int main(void)
{
    static char *a[] = {(char *)"leetcode", (char *)"leetcode", (char *)"codeforces"};
    static char *b[] = {(char *)"a", (char *)"b", (char *)"c", (char *)"a", (char *)"a"};
    static char *c[] = {(char *)"z", (char *)"z", (char *)"z"};
    static char *d[] = {(char *)"a", (char *)"b"};

    CHECK_EQ_INT(maxDistanceBetweenUnequalWords(a, 3), 3);
    CHECK_EQ_INT(maxDistanceBetweenUnequalWords(b, 5), 4);
    CHECK_EQ_INT(maxDistanceBetweenUnequalWords(c, 3), 0);
    CHECK_EQ_INT(maxDistanceBetweenUnequalWords(d, 2), 2);

    puts("3706. Maximum Distance Between Unequal Words in Array II: OK");
    return 0;
}
