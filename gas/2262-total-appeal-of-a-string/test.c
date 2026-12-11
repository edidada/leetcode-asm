#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

long long appealSum(char *s);

int main(void)
{
    char s1[] = "abbca";
    CHECK_EQ_INT(appealSum(s1), 28);

    char s2[] = "code";
    CHECK_EQ_INT(appealSum(s2), 20);

    char s3[] = "a";
    CHECK_EQ_INT(appealSum(s3), 1);

    char s4[] = "aaa";
    CHECK_EQ_INT(appealSum(s4), 6);

    char s5[] = "abcdefghijklmnopqrstuvwxyz";
    CHECK_EQ_INT(appealSum(s5), 3276);

    puts("2262. Total Appeal of A String: OK");
    return 0;
}
