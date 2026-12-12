#include "test_util.h"

long long minimumSteps(char *s);

int main(void)
{
    char s1[] = "101";
    CHECK_EQ_INT(minimumSteps(s1), 1);

    char s2[] = "100";
    CHECK_EQ_INT(minimumSteps(s2), 2);

    char s3[] = "0111";
    CHECK_EQ_INT(minimumSteps(s3), 0);

    char s4[] = "1100";
    CHECK_EQ_INT(minimumSteps(s4), 4);

    char s5[] = "1000000000";
    CHECK_EQ_INT(minimumSteps(s5), 9);

    puts("2938. Separate Black and White Balls: OK");
    return 0;
}
