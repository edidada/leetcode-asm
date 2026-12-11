#include "test_util.h"

int findMinimumOperations(char *s1, char *s2, char *s3);

int main(void)
{
    char a1[] = "abc", b1[] = "abb", c1[] = "ab";
    CHECK_EQ_INT(findMinimumOperations(a1, b1, c1), 2);

    char a2[] = "dac", b2[] = "bac", c2[] = "cac";
    CHECK_EQ_INT(findMinimumOperations(a2, b2, c2), -1);

    char a3[] = "a", b3[] = "a", c3[] = "a";
    CHECK_EQ_INT(findMinimumOperations(a3, b3, c3), 0);

    char a4[] = "abcdef", b4[] = "abxyz", c4[] = "ab";
    CHECK_EQ_INT(findMinimumOperations(a4, b4, c4), 7);

    puts("2937. Make Three Strings Equal: OK");
    return 0;
}
