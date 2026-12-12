#include <stdbool.h>
#include "test_util.h"

char *mapWordWeights(char **words, int wordsSize, int *weights, int weightsSize);

int main(void)
{
    char *w1[] = {"abcd", "def"};
    int wt1[26] = {0};
    wt1[0] = 1; wt1[1] = 2; wt1[2] = 3; wt1[3] = 4; wt1[4] = 5; wt1[5] = 6;
    CHECK_STR_EQ(mapWordWeights(w1, 2, wt1, 26), "pk");

    char *w2[] = {"a"};
    int wt2[26] = {0};
    wt2[0] = 26;
    CHECK_STR_EQ(mapWordWeights(w2, 1, wt2, 26), "z");

    char *w3[] = {"aa", "zz"};
    int wt3[26] = {0};
    wt3[0] = 1;
    wt3[25] = 3;
    CHECK_STR_EQ(mapWordWeights(w3, 2, wt3, 26), "xt");

    puts("3838. Weighted Word Mapping: OK");
    return 0;
}