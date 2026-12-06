#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int countSubIslands(int **grid1, int grid1Size, int *grid1ColSize,
                    int **grid2, int grid2Size, int *grid2ColSize);

static void check_case(int **g1, int **g2, int rows, int *cols1, int *cols2,
                       int expected)
{
    CHECK_EQ_INT(countSubIslands(g1, rows, cols1, g2, rows, cols2), expected);
}

int main(void)
{
    int a1[2][2] = {{1, 1}, {1, 1}};
    int b1[2][2] = {{1, 1}, {1, 1}};
    int *g1a[] = {a1[0], a1[1]};
    int *g2a[] = {b1[0], b1[1]};
    int ca[] = {2, 2};
    check_case(g1a, g2a, 2, ca, ca, 1);

    int a2[2][2] = {{1, 1}, {1, 0}};
    int b2[2][2] = {{1, 1}, {1, 1}};
    int *g1b[] = {a2[0], a2[1]};
    int *g2b[] = {b2[0], b2[1]};
    check_case(g1b, g2b, 2, ca, ca, 0);

    int a3[2][2] = {{1, 0}, {0, 1}};
    int b3[2][2] = {{1, 0}, {0, 1}};
    int *g1c[] = {a3[0], a3[1]};
    int *g2c[] = {b3[0], b3[1]};
    check_case(g1c, g2c, 2, ca, ca, 2);

    int a4[1][1] = {{0}};
    int b4[1][1] = {{0}};
    int *g1d[] = {a4[0]};
    int *g2d[] = {b4[0]};
    int cd[] = {1};
    check_case(g1d, g2d, 1, cd, cd, 0);

    int a5[3][3] = {{1, 1, 0}, {0, 1, 0}, {0, 0, 1}};
    int b5[3][3] = {{1, 1, 0}, {0, 0, 0}, {0, 0, 1}};
    int *g1e[] = {a5[0], a5[1], a5[2]};
    int *g2e[] = {b5[0], b5[1], b5[2]};
    int ce[] = {3, 3, 3};
    check_case(g1e, g2e, 3, ce, ce, 2);

    puts("1905. Count Sub Islands: OK");
    return 0;
}
