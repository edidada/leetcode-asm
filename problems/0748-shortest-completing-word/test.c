#include <stdbool.h>
#include "test_util.h"

char *shortestCompletingWord(char *licensePlate, char **words, int wordsSize);

int main(void)
{
    char *w1[] = {"step", "steps", "stripe", "stepple"};
    CHECK_STR_EQ(shortestCompletingWord("1s3 PSt", w1, 4), "steps");

    char *w2[] = {"looks", "pest", "stew", "show"};
    CHECK_STR_EQ(shortestCompletingWord("1s3 456", w2, 4), "pest");

    char *w3[] = {"abccdef", "caaacab", "cbca"};
    CHECK_STR_EQ(shortestCompletingWord("aBc 12c", w3, 3), "cbca");

    puts("748. Shortest Completing Word: OK");
    return 0;
}