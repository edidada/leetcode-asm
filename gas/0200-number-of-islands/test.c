#include "test_util.h"

int numIslands(char **grid, int rows, int cols);

static char *row(char *s) { return s; }

int main(void)
{
    char a0[] = "11110";
    char a1[] = "11010";
    char a2[] = "11000";
    char a3[] = "00000";
    char *g1[] = {row(a0), row(a1), row(a2), row(a3)};
    CHECK_EQ_INT(numIslands(g1, 4, 5), 1);

    char b0[] = "11000";
    char b1[] = "11000";
    char b2[] = "00100";
    char b3[] = "00011";
    char *g2[] = {row(b0), row(b1), row(b2), row(b3)};
    CHECK_EQ_INT(numIslands(g2, 4, 5), 3);

    char c0[] = "1";
    char *g3[] = {row(c0)};
    CHECK_EQ_INT(numIslands(g3, 1, 1), 1);

    char d0[] = "0";
    char *g4[] = {row(d0)};
    CHECK_EQ_INT(numIslands(g4, 1, 1), 0);

    puts("200. Number of Islands: OK");
    return 0;
}
