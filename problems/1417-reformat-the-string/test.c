#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

char *reformat(char *s);

int main(void)
{
    CHECK_STR_EQ(reformat("a0b1c2"), "a0b1c2");
    CHECK_STR_EQ(reformat("covid2019"), "c2o0v1i9d");
    CHECK_STR_EQ(reformat("ab123"), "1a2b3");
    CHECK_STR_EQ(reformat("1a"), "a1");
    CHECK_STR_EQ(reformat("aa11"), "a1a1");
    CHECK_STR_EQ(reformat("abc12"), "a1b2c");
    CHECK_STR_EQ(reformat("abcd123"), "a1b2c3d");
    CHECK_STR_EQ(reformat("a1b2c3"), "a1b2c3");
    CHECK_STR_EQ(reformat("a"), "a");
    CHECK_STR_EQ(reformat("1"), "1");
    CHECK_STR_EQ(reformat(""), "");
    CHECK_STR_EQ(reformat("leetcode"), "");
    CHECK_STR_EQ(reformat("1229857369"), "");
    CHECK_STR_EQ(reformat("ab"), "");
    CHECK_STR_EQ(reformat("abc"), "");

    puts("1417. Reformat The String: OK");
    return 0;
}
