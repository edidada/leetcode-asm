#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

bool checkTwoChessboards(char *coordinate1, char *coordinate2);

int main(void)
{
    char a1[] = "a1";
    char b1[] = "c3";
    CHECK(checkTwoChessboards(a1, b1));

    char a2[] = "a1";
    char b2[] = "h3";
    CHECK(!checkTwoChessboards(a2, b2));

    char a3[] = "a1";
    char b3[] = "h8";
    CHECK(checkTwoChessboards(a3, b3));

    char a4[] = "b2";
    char b4[] = "d4";
    CHECK(checkTwoChessboards(a4, b4));

    char a5[] = "c5";
    char b5[] = "f2";
    CHECK(checkTwoChessboards(a5, b5));

    char a6[] = "a2";
    char b6[] = "b1";
    CHECK(checkTwoChessboards(a6, b6));

    char a7[] = "a1";
    char b7[] = "b1";
    CHECK(!checkTwoChessboards(a7, b7));

    puts("3274. Check if Two Chessboard Squares Have the Same Color: OK");
    return 0;
}
