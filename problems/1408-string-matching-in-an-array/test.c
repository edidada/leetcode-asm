#include <stdbool.h>
#include "test_util.h"

char **stringMatching(char **words, int wordsSize, int *returnSize);

int main(void)
{
    char *a[] = {"mass", "as", "hero", "superhero"};
    int rs = 0;
    char **r = stringMatching(a, 4, &rs);
    CHECK_EQ_INT(rs, 2);

    char *b[] = {"leetcode", "et", "code"};
    int rs2 = 0;
    char **r2 = stringMatching(b, 3, &rs2);
    CHECK_EQ_INT(rs2, 2);

    char *c[] = {"blue", "green", "bu"};
    int rs3 = 0;
    char **r3 = stringMatching(c, 3, &rs3);
    CHECK_EQ_INT(rs3, 0);

    (void)r;
    (void)r2;
    (void)r3;

    puts("1408. String Matching in an Array: OK");
    return 0;
}