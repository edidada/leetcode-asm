#include "leetcode.h"
#include "test_util.h"

char **findWords(char **words, int wordsSize, int *returnSize);

int main(void)
{
    char *w[] = {"Hello", "Alaska", "Dad", "Peace"};
    int n = 0;
    char **r = findWords(w, 4, &n);
    CHECK_EQ_INT(n, 2);
    CHECK_STR_EQ(r[0], "Alaska");
    CHECK_STR_EQ(r[1], "Dad");

    char *w2[] = {"adsdf", "sfd"};
    int n2 = 0;
    char **r2 = findWords(w2, 2, &n2);
    CHECK_EQ_INT(n2, 2);

    char *w3[] = {"A", "b"};
    int n3 = 0;
    char **r3 = findWords(w3, 2, &n3);
    CHECK_EQ_INT(n3, 2);

    char *w4[] = {"qz", "wq"};
    int n4 = 0;
    char **r4 = findWords(w4, 2, &n4);
    CHECK_EQ_INT(n4, 1);
    CHECK_STR_EQ(r4[0], "wq");

    puts("500. Keyboard Row: OK");
    return 0;
}
