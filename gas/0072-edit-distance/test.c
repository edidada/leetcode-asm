#include "test_util.h"

int editDistance(char *word1, char *word2);

int main(void)
{
    CHECK_EQ_INT(editDistance("horse", "ros"), 3);
    CHECK_EQ_INT(editDistance("intention", "execution"), 5);
    CHECK_EQ_INT(editDistance("", ""), 0);
    CHECK_EQ_INT(editDistance("a", ""), 1);
    CHECK_EQ_INT(editDistance("", "abc"), 3);
    CHECK_EQ_INT(editDistance("abc", "abc"), 0);

    puts("72. Edit Distance: OK");
    return 0;
}
