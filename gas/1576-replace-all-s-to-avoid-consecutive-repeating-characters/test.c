#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

char *modifyString(char *s);

int main(void)
{
    char s1[] = "?zs";
    CHECK_STR_EQ(modifyString(s1), "azs");

    char s2[] = "ubv?w";
    CHECK_STR_EQ(modifyString(s2), "ubvaw");

    char s3[] = "j?qg??b";
    CHECK_STR_EQ(modifyString(s3), "jaqgacb");

    char s4[] = "??";
    CHECK_STR_EQ(modifyString(s4), "ab");

    char s5[] = "a?b";
    CHECK_STR_EQ(modifyString(s5), "acb");

    puts("1576. Replace All ?'s to Avoid Consecutive Repeating Characters: OK");
    return 0;
}
