#include "test_util.h"

int isItPossible(char *word1, char *word2);

int main(void)
{
    CHECK_EQ_INT(isItPossible("ac", "b"), 0);
    CHECK_EQ_INT(isItPossible("abcc", "aab"), 1);
    CHECK_EQ_INT(isItPossible("abcde", "fghij"), 1);
    CHECK_EQ_INT(isItPossible("a", "a"), 1);

    puts("2531. Make Number of Distinct Characters Equal: OK");
    return 0;
}
