#include "test_util.h"

char **wordSubsets(char **words1, int words1Size, char **words2, int words2Size, int *returnSize);

int main(void)
{
    char *w1[5] = {"amazon", "apple", "facebook", "google", "leetcode"};
    char *b1[2] = {"e", "o"};
    int n = 0;
    char **r1 = wordSubsets(w1, 5, b1, 2, &n);
    CHECK_EQ_INT(n, 3);
    CHECK_STR_EQ(r1[0], "facebook");
    CHECK_STR_EQ(r1[1], "google");
    CHECK_STR_EQ(r1[2], "leetcode");

    char *b2[3] = {"ec", "oc", "ceo"};
    char **r2 = wordSubsets(w1, 5, b2, 3, &n);
    CHECK_EQ_INT(n, 2);
    CHECK_STR_EQ(r2[0], "facebook");
    CHECK_STR_EQ(r2[1], "leetcode");
    puts("916. Word Subsets: OK");
    return 0;
}