#include "leetcode.h"
#include "test_util.h"
#include <string.h>

void solve(char **board, int boardSize, int *boardColSize);

int main(void)
{
    char r0[] = "XXXX";
    char r1[] = "XOOX";
    char r2[] = "XXOX";
    char r3[] = "XOXX";
    char *b[] = {r0, r1, r2, r3};
    int cs = 4;
    solve(b, 4, &cs);
    CHECK_STR_EQ(r0, "XXXX");
    CHECK_STR_EQ(r1, "XXXX");
    CHECK_STR_EQ(r2, "XXXX");
    CHECK_STR_EQ(r3, "XOXX");

    char c0[] = "X";
    char *b2[] = {c0};
    int cs2 = 1;
    solve(b2, 1, &cs2);
    CHECK_STR_EQ(c0, "X");

    char d0[] = "OO";
    char d1[] = "OO";
    char *b3[] = {d0, d1};
    int cs3 = 2;
    solve(b3, 2, &cs3);
    CHECK_STR_EQ(d0, "OO");
    CHECK_STR_EQ(d1, "OO");

    puts("130. Surrounded Regions: OK");
    return 0;
}