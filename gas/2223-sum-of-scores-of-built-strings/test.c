#include "test_util.h"

long long sumScores(char *s);

int main(void)
{
    CHECK_EQ_INT(sumScores("babab"), 9);
    CHECK_EQ_INT(sumScores("azb"), 3);
    CHECK_EQ_INT(sumScores("a"), 1);
    CHECK_EQ_INT(sumScores("aaaa"), 10);
    puts("2223. Sum of Scores of Built Strings: OK");
    return 0;
}
