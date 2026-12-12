#include <stdbool.h>
#include "test_util.h"

char *makeLargestSpecial(char *s);

int main(void)
{
    char s1[9] = "11011000";
    CHECK_STR_EQ(makeLargestSpecial(s1), "11100100");

    char s2[3] = "10";
    CHECK_STR_EQ(makeLargestSpecial(s2), "10");

    char s3[7] = "101010";
    CHECK_STR_EQ(makeLargestSpecial(s3), "101010");


    puts("761. Special Binary String: OK");
    return 0;
}