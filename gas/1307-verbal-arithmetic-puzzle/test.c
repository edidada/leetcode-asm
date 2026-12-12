#include <stdbool.h>
#include "test_util.h"

bool isSolvable(char **words, int wordsSize, char *result);

int main(void)
{
    char w1a[] = "SEND", w1b[] = "MORE", r1[] = "MONEY";
    char *a[2] = {w1a, w1b};
    CHECK_EQ_INT(isSolvable(a, 2, r1), 1);

    char w2a[] = "SIX", w2b[] = "SEVEN", w2c[] = "SEVEN", r2[] = "TWENTY";
    char *b[3] = {w2a, w2b, w2c};
    CHECK_EQ_INT(isSolvable(b, 3, r2), 1);

    char w3a[] = "LEET", w3b[] = "CODE", r3[] = "POINT";
    char *c[2] = {w3a, w3b};
    CHECK_EQ_INT(isSolvable(c, 2, r3), 0);

    char w4a[] = "A", w4b[] = "B", r4[] = "A";
    char *d[2] = {w4a, w4b};
    CHECK_EQ_INT(isSolvable(d, 2, r4), 1);

    char w5a[] = "AB", w5b[] = "CD", r5[] = "EF";
    char *e[2] = {w5a, w5b};
    CHECK_EQ_INT(isSolvable(e, 2, r5), 1);
    puts("1307. Verbal Arithmetic Puzzle: OK");
    return 0;
}