#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

char **twoEditWords(char **queries, int queriesSize, char **dictionary,
                    int dictionarySize, int *returnSize);

int main(void)
{
    static char *q1[] = {(char *)"word", (char *)"note", (char *)"ants", (char *)"wood"};
    static char *d1[] = {(char *)"wood", (char *)"joke", (char *)"moat"};
    int n1 = 0;
    char **r1 = twoEditWords(q1, 4, d1, 3, &n1);
    CHECK_EQ_INT(n1, 3);
    CHECK_STR_EQ(r1[0], "word");
    CHECK_STR_EQ(r1[1], "note");
    CHECK_STR_EQ(r1[2], "wood");

    static char *q2[] = {(char *)"abcd", (char *)"wxyz"};
    static char *d2[] = {(char *)"abcz", (char *)"wxyy"};
    int n2 = 0;
    char **r2 = twoEditWords(q2, 2, d2, 2, &n2);
    CHECK_EQ_INT(n2, 2);
    CHECK_STR_EQ(r2[0], "abcd");
    CHECK_STR_EQ(r2[1], "wxyz");

    static char *q3[] = {(char *)"aaaa"};
    static char *d3[] = {(char *)"bbbb"};
    int n3 = 0;
    char **r3 = twoEditWords(q3, 1, d3, 1, &n3);
    CHECK_EQ_INT(n3, 0);
    (void)r3;

    static char *q4[] = {(char *)"abc", (char *)"xyz"};
    static char *d4[] = {(char *)"abc"};
    int n4 = 0;
    char **r4 = twoEditWords(q4, 2, d4, 1, &n4);
    CHECK_EQ_INT(n4, 1);
    CHECK_STR_EQ(r4[0], "abc");

    puts("2452. Words Within Two Edits of Dictionary: OK");
    return 0;
}
