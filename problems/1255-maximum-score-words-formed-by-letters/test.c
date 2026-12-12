#include "test_util.h"

int maxScoreWords(char **words, int wordsSize, char *letters, int lettersSize,
                  int *score, int scoreSize);

int main(void)
{
    int sc[26] = {1, 0, 9, 5, 0, 0, 3, 0, 0, 0, 0, 0, 0, 0, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0};
    char *w1[] = {"dog", "cat", "dad", "good"};
    char l1[] = "aacdddgoo";
    CHECK_EQ_INT(maxScoreWords(w1, 4, l1, 9, sc, 26), 23);

    char *w2[] = {"a"};
    char l2[] = "a";
    CHECK_EQ_INT(maxScoreWords(w2, 1, l2, 1, sc, 26), 1);

    char *w3[] = {"a"};
    char l3[] = "b";
    CHECK_EQ_INT(maxScoreWords(w3, 1, l3, 1, sc, 26), 0);

    char *w4[] = {"xxxz", "ax", "bx", "cx"};
    char l4[] = "zazbzxcx";
    int sc2[26] = {[23] = 10};
    CHECK_EQ_INT(maxScoreWords(w4, 4, l4, 8, sc2, 26), 20);
    puts("1255. Maximum Score Words Formed by Letters: OK");
    return 0;
}