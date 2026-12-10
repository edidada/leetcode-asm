#include "test_util.h"

int maxLength(char **arr, int arrSize);

int main(void)
{
    char *a[] = {"un", "iq", "ue"};
    CHECK_EQ_INT(maxLength(a, 3), 4);

    char *b[] = {"cha", "r", "act", "ers"};
    CHECK_EQ_INT(maxLength(b, 4), 6);

    char *c[] = {"abcdefghijklmnopqrstuvwxyz"};
    CHECK_EQ_INT(maxLength(c, 1), 26);

    char *d[] = {"yy", "bkhwmpbiisbldzknpm"};
    CHECK_EQ_INT(maxLength(d, 2), 0);

    char *e[] = {"a", "b", "c", "d", "e", "f", "g", "h", "i", "j", "k", "l", "m",
                 "n", "o", "p", "q", "r", "s", "t", "u", "v", "w", "x", "y", "z"};
    CHECK_EQ_INT(maxLength(e, 26), 26);
    puts("1239. Maximum Length of a Concatenated String with Unique Characters: OK");
    return 0;
}