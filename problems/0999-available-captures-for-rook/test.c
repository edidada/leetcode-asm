#include <stdbool.h>
#include "test_util.h"

int numRookCaptures(char **board, int boardSize, int *boardColSize);

static void mk(char **rows, const char *a, const char *b, const char *c, const char *d,
               const char *e, const char *f, const char *g, const char *h, char buf[8][9])
{
    const char *src[8] = {a, b, c, d, e, f, g, h};
    for (int i = 0; i < 8; i++) {
        for (int j = 0; j < 8; j++) buf[i][j] = src[i][j];
        buf[i][8] = 0;
        rows[i] = buf[i];
    }
}

int main(void)
{
    char b1[8][9];
    char *r1[8];
    int cs[8] = {8, 8, 8, 8, 8, 8, 8, 8};
    mk(r1, "........", "...p....", "...R...p", "........", "........", "...p....", "........", "........", b1);
    CHECK_EQ_INT(numRookCaptures(r1, 8, cs), 3);

    char b2[8][9];
    char *r2[8];
    mk(r2, "........", ".ppppp..", ".ppBpp..", ".pBRRp..", ".ppBpp..", ".ppppp..", "........", "........", b2);
    CHECK_EQ_INT(numRookCaptures(r2, 8, cs), 0);

    char b3[8][9];
    char *r3[8];
    mk(r3, "........", "...p....", "...p....", "pp.R.pB.", "........", "...B....", "...p....", "........", b3);
    CHECK_EQ_INT(numRookCaptures(r3, 8, cs), 3);

    puts("999. Available Captures for Rook: OK");
    return 0;
}