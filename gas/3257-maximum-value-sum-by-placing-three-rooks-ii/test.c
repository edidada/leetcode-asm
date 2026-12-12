#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

long long maximumValueSum(int **board, int boardSize, int *boardColSize);

int main(void)
{
    int a0[] = {-3, 1, 1, 1};
    int a1[] = {-3, 1, -3, 1};
    int a2[] = {-3, 2, 1, 1};
    int *g1[] = {a0, a1, a2};
    int s1[] = {4, 4, 4};
    CHECK_EQ_INT(maximumValueSum(g1, 3, s1), 4);

    int b0[] = {1, 2, 3};
    int b1[] = {4, 5, 6};
    int b2[] = {7, 8, 9};
    int *g2[] = {b0, b1, b2};
    int s2[] = {3, 3, 3};
    CHECK_EQ_INT(maximumValueSum(g2, 3, s2), 15);

    int c0[] = {-1, -2, -3};
    int c1[] = {-4, -5, -6};
    int c2[] = {-7, -8, -9};
    int *g3[] = {c0, c1, c2};
    int s3[] = {3, 3, 3};
    CHECK_EQ_INT(maximumValueSum(g3, 3, s3), -15);

    int d0[] = {10, 1, 1, 1};
    int d1[] = {1, 10, 1, 1};
    int d2[] = {1, 1, 10, 1};
    int d3[] = {1, 1, 1, 10};
    int *g4[] = {d0, d1, d2, d3};
    int s4[] = {4, 4, 4, 4};
    CHECK_EQ_INT(maximumValueSum(g4, 4, s4), 30);

    int e0[] = {1, 1, 1};
    int e1[] = {1, 1, 1};
    int e2[] = {1, 1, 1};
    int *g5[] = {e0, e1, e2};
    int s5[] = {3, 3, 3};
    CHECK_EQ_INT(maximumValueSum(g5, 3, s5), 3);

    puts("3257. Maximum Value Sum by Placing Three Rooks II: OK");
    return 0;
}
