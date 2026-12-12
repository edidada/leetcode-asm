#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int winningPlayerCount(int n, int **pick, int pickSize, int *pickColSize);

int main(void)
{
    int p1[] = {0, 0};
    int p2[] = {1, 0};
    int p3[] = {1, 1};
    int p4[] = {2, 2};
    int p5[] = {2, 2};
    int *g1[] = {p1, p2, p3, p4, p5};
    int s1[] = {2, 2, 2, 2, 2};
    CHECK_EQ_INT(winningPlayerCount(4, g1, 5, s1), 1);

    int q1[] = {0, 0};
    int q2[] = {1, 1};
    int q3[] = {1, 1};
    int *g2[] = {q1, q2, q3};
    int s2[] = {2, 2, 2};
    CHECK_EQ_INT(winningPlayerCount(2, g2, 3, s2), 2);

    int r1[] = {0, 1};
    int r2[] = {0, 1};
    int r3[] = {1, 2};
    int r4[] = {1, 2};
    int r5[] = {2, 0};
    int *g3[] = {r1, r2, r3, r4, r5};
    int s3[] = {2, 2, 2, 2, 2};
    CHECK_EQ_INT(winningPlayerCount(3, g3, 5, s3), 2);

    int t1[] = {1, 0};
    int *g4[] = {t1};
    int s4[] = {2};
    CHECK_EQ_INT(winningPlayerCount(2, g4, 1, s4), 0);

    puts("3238. Find the Number of Winning Players: OK");
    return 0;
}
