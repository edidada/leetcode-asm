#include "leetcode.h"
#include "test_util.h"

void gameOfLife(int **board, int boardSize, int *boardColSize);

int main(void)
{
    int r0[] = {0, 1, 0};
    int r1[] = {0, 0, 1};
    int r2[] = {1, 1, 1};
    int r3[] = {0, 0, 0};
    int *b[] = {r0, r1, r2, r3};
    int cols[] = {3, 3, 3, 3};
    gameOfLife(b, 4, cols);
    int e0[] = {0, 0, 0};
    int e1[] = {1, 0, 1};
    int e2[] = {0, 1, 1};
    int e3[] = {0, 1, 0};
    CHECK_INT_ARRAY(r0, e0, 3);
    CHECK_INT_ARRAY(r1, e1, 3);
    CHECK_INT_ARRAY(r2, e2, 3);
    CHECK_INT_ARRAY(r3, e3, 3);

    int q0[] = {1, 1};
    int q1[] = {1, 0};
    int *b2[] = {q0, q1};
    int cols2[] = {2, 2};
    gameOfLife(b2, 2, cols2);
    int f0[] = {1, 1};
    int f1[] = {1, 1};
    CHECK_INT_ARRAY(q0, f0, 2);
    CHECK_INT_ARRAY(q1, f1, 2);

    puts("289. Game of Life: OK");
    return 0;
}
