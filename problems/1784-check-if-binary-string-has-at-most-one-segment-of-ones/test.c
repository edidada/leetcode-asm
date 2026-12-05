#include <stdbool.h>
#include <stdint.h>

#include "test_util.h"

bool checkOnesSegment(char *s);

int main(void)
{
    char a1[] = "1001";
    CHECK(!checkOnesSegment(a1));

    char a2[] = "110";
    CHECK(checkOnesSegment(a2));

    char a3[] = "1";
    CHECK(checkOnesSegment(a3));

    char a4[] = "10";
    CHECK(checkOnesSegment(a4));

    char a5[] = "0";
    CHECK(checkOnesSegment(a5));

    char a6[] = "101";
    CHECK(!checkOnesSegment(a6));

    char a7[] = "111";
    CHECK(checkOnesSegment(a7));

    char a8[] = "1000";
    CHECK(checkOnesSegment(a8));

    char a9[] = "010";
    CHECK(checkOnesSegment(a9));

    char a10[] = "001100";
    CHECK(!checkOnesSegment(a10));

    puts("1784. Check if Binary String Has at Most One Segment of Ones: OK");
    return 0;
}
