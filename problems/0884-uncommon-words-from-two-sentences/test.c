#include <stdbool.h>
#include "test_util.h"

char **uncommonFromSentences(char *s1, char *s2, int *returnSize);

int main(void)
{
    int rs = 0;
    char **r = uncommonFromSentences("this apple is sweet", "this apple is sour", &rs);
    CHECK_EQ_INT(rs, 2);
    CHECK_STR_EQ(r[0], "sweet");
    CHECK_STR_EQ(r[1], "sour");

    int rs2 = 0;
    char **r2 = uncommonFromSentences("apple apple", "banana", &rs2);
    CHECK_EQ_INT(rs2, 1);
    CHECK_STR_EQ(r2[0], "banana");

    int rs3 = 0;
    char **r3 = uncommonFromSentences("a b", "a b", &rs3);
    CHECK_EQ_INT(rs3, 0);

    int rs4 = 0;
    char **r4 = uncommonFromSentences("x", "x x y", &rs4);
    CHECK_EQ_INT(rs4, 1);
    CHECK_STR_EQ(r4[0], "y");

    (void)r3;

    puts("884. Uncommon Words from Two Sentences: OK");
    return 0;
}