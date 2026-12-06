#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

bool checkMove(char **board, int boardSize, int *boardColSize,
               int rMove, int cMove, char color);

int main(void)
{
    char b1r0[] = "...";
    char b1r1[] = ".WB";
    char b1r2[] = "...";
    char *b1[] = {b1r0, b1r1, b1r2};
    int c1[] = {3, 3, 3};
    CHECK(checkMove(b1, 3, c1, 1, 0, 'B'));

    char b2r0[] = "...";
    char b2r1[] = ".WB";
    char b2r2[] = "...";
    char *b2[] = {b2r0, b2r1, b2r2};
    int c2[] = {3, 3, 3};
    CHECK(!checkMove(b2, 3, c2, 0, 0, 'B'));

    char b3r0[] = "...";
    char b3r1[] = ".WW";
    char b3r2[] = "...";
    char *b3[] = {b3r0, b3r1, b3r2};
    int c3[] = {3, 3, 3};
    CHECK(!checkMove(b3, 3, c3, 1, 0, 'B'));

    char b4r0[] = "..B";
    char b4r1[] = ".W.";
    char b4r2[] = "...";
    char *b4[] = {b4r0, b4r1, b4r2};
    int c4[] = {3, 3, 3};
    CHECK(checkMove(b4, 3, c4, 2, 0, 'B'));

    char b5r0[] = "...";
    char b5r1[] = ".BB";
    char b5r2[] = "...";
    char *b5[] = {b5r0, b5r1, b5r2};
    int c5[] = {3, 3, 3};
    CHECK(!checkMove(b5, 3, c5, 1, 0, 'B'));

    puts("1958. Check if Move is Legal: OK");
    return 0;
}
