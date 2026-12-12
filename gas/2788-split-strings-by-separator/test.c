#include <stdbool.h>
#include "test_util.h"

char **splitWordsBySeparator(char **words, int wordsSize, char separator, int *returnSize);

int main(void)
{
    char *a[] = {"one.two.three", "four.five", "six"};
    int rs = 0;
    char **r = splitWordsBySeparator(a, 3, '.', &rs);
    CHECK_EQ_INT(rs, 6);
    CHECK_STR_EQ(r[0], "one");
    CHECK_STR_EQ(r[1], "two");
    CHECK_STR_EQ(r[2], "three");
    CHECK_STR_EQ(r[3], "four");
    CHECK_STR_EQ(r[4], "five");
    CHECK_STR_EQ(r[5], "six");

    char *b[] = {"$easy$", "$problem$"};
    int rs2 = 0;
    char **r2 = splitWordsBySeparator(b, 2, '$', &rs2);
    CHECK_EQ_INT(rs2, 2);
    CHECK_STR_EQ(r2[0], "easy");
    CHECK_STR_EQ(r2[1], "problem");

    char *c[] = {"|||"};
    int rs3 = 0;
    char **r3 = splitWordsBySeparator(c, 1, '|', &rs3);
    CHECK_EQ_INT(rs3, 0);

    (void)r3;

    puts("2788. Split Strings by Separator: OK");
    return 0;
}