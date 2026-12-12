#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int maxMoves(int kx, int ky, int **positions, int positionsSize,
             int *positionsColSize);

int main(void)
{
    int a0[] = {1, 2};
    int *p1[] = {a0};
    int c1[] = {2};
    CHECK_EQ_INT(maxMoves(0, 0, p1, 1, c1), 1);

    int b0[] = {1, 2};
    int b1[] = {2, 1};
    int *p2[] = {b0, b1};
    int c2[] = {2, 2};
    CHECK_EQ_INT(maxMoves(0, 0, p2, 2, c2), 3);

    int d0[] = {0, 0};
    int *p3[] = {d0};
    int c3[] = {2};
    CHECK_EQ_INT(maxMoves(1, 1, p3, 1, c3), 4);

    int e0[] = {2, 3};
    int *p4[] = {e0};
    int c4[] = {2};
    CHECK_EQ_INT(maxMoves(0, 4, p4, 1, c4), 1);

    int f0[] = {3, 2};
    int *p5[] = {f0};
    int c5[] = {2};
    CHECK_EQ_INT(maxMoves(1, 1, p5, 1, c5), 1);

    puts("3283. Maximum Number of Moves to Kill All Pawns: OK");
    return 0;
}
