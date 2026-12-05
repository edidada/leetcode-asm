#include <stdbool.h>
#include <stdint.h>

#include "test_util.h"

bool squareIsWhite(char *coordinates);

int main(void)
{
    char a1[] = "a1";
    CHECK(!squareIsWhite(a1));

    char a2[] = "h3";
    CHECK(squareIsWhite(a2));

    char a3[] = "c7";
    CHECK(!squareIsWhite(a3));

    char a4[] = "a2";
    CHECK(squareIsWhite(a4));

    char a5[] = "b1";
    CHECK(squareIsWhite(a5));

    char a6[] = "h8";
    CHECK(!squareIsWhite(a6));

    char a7[] = "d4";
    CHECK(!squareIsWhite(a7));

    char a8[] = "e5";
    CHECK(!squareIsWhite(a8));

    char a9[] = "a8";
    CHECK(squareIsWhite(a9));

    char a10[] = "g2";
    CHECK(squareIsWhite(a10));

    puts("1812. Determine Color of a Chessboard Square: OK");
    return 0;
}
