#include <string.h>
#include "test_util.h"

char *alphabetBoardPath(char *target);

int main(void)
{
    char *r;

    r = alphabetBoardPath("leet");
    CHECK_STR_EQ(r, "DDR!UURRR!!DDD!");

    r = alphabetBoardPath("code");
    CHECK_STR_EQ(r, "RR!DDRR!UUL!R!");

    r = alphabetBoardPath("zdz");
    CHECK_STR_EQ(r, "DDDDD!UUUUURRR!LLLDDDDD!");

    r = alphabetBoardPath("a");
    CHECK_STR_EQ(r, "!");
    puts("1138. Alphabet Board Path: OK");
    return 0;
}