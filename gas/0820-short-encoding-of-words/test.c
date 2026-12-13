#include "leetcode.h"
#include "test_util.h"

int minimumLengthEncoding(char **words, int wordsSize);

int main(void)
{
    char *w1[] = {"time", "me", "bell"};
    CHECK_EQ_INT(minimumLengthEncoding(w1, 3), 10);

    char *w2[] = {"t"};
    CHECK_EQ_INT(minimumLengthEncoding(w2, 1), 2);

    char *w3[] = {"me", "time"};
    CHECK_EQ_INT(minimumLengthEncoding(w3, 2), 5);

    char *w4[] = {"me", "time", "bell", "ll", "ell"};
    CHECK_EQ_INT(minimumLengthEncoding(w4, 5), 10);

    puts("820. Short Encoding of Words: OK");
    return 0;
}