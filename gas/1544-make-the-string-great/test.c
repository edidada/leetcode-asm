#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

char *makeGood(char *s);

int main(void)
{
    CHECK_STR_EQ(makeGood("leEeetcode"), "leetcode");
    CHECK_STR_EQ(makeGood("abBAcC"), "");
    CHECK_STR_EQ(makeGood("s"), "s");
    CHECK_STR_EQ(makeGood("Pp"), "");
    CHECK_STR_EQ(makeGood("aA"), "");
    CHECK_STR_EQ(makeGood("aa"), "aa");
    CHECK_STR_EQ(makeGood("aAbB"), "");
    CHECK_STR_EQ(makeGood("abBcC"), "a");
    CHECK_STR_EQ(makeGood("Hello"), "Hello");
    CHECK_STR_EQ(makeGood("Ee"), "");
    CHECK_STR_EQ(makeGood(""), "");
    CHECK_STR_EQ(makeGood("mC"), "mC");

    puts("1544. Make The String Great: OK");
    return 0;
}
