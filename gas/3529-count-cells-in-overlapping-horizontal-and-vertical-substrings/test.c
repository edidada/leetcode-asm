#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int countCells(char **grid, int gridSize, int *gridColSize, char *pattern);

int main(void)
{
    char *g1[] = {"aa", "aa"};
    int c1[] = {2, 2};
    CHECK_EQ_INT(countCells(g1, 2, c1, "aa"), 4);

    char *g2[] = {"ab", "ab"};
    int c2[] = {2, 2};
    CHECK_EQ_INT(countCells(g2, 2, c2, "ab"), 2);

    char *g3[] = {"aba", "bab"};
    int c3[] = {3, 3};
    CHECK_EQ_INT(countCells(g3, 2, c3, "ab"), 4);

    char *g4[] = {"ab", "ca"};
    int c4[] = {2, 2};
    CHECK_EQ_INT(countCells(g4, 2, c4, "bc"), 0);

    char *g5[] = {"abc", "bca"};
    int c5[] = {3, 3};
    CHECK_EQ_INT(countCells(g5, 2, c5, "abc"), 0);

    char *g6[] = {"abcd", "efgh"};
    int c6[] = {4, 4};
    CHECK_EQ_INT(countCells(g6, 2, c6, "zz"), 0);

    puts("3529. Count Cells in Overlapping Horizontal and Vertical Substrings: OK");
    return 0;
}
