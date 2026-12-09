#include <stdbool.h>
#include "test_util.h"

int minQueenMoves(int *source, int *target, int targetSize);

int main(void)
{
    int s0[] = {8, 1}, t0[] = {1, 8};
    CHECK_EQ_INT(minQueenMoves(s0, t0, 2), 1);
    int s1[] = {1, 1}, t1[] = {1, 1};
    CHECK_EQ_INT(minQueenMoves(s1, t1, 2), 0);
    int s2[] = {1, 1}, t2[] = {2, 3};
    CHECK_EQ_INT(minQueenMoves(s2, t2, 2), 2);
    int s3[] = {4, 4}, t3[] = {4, 8};
    CHECK_EQ_INT(minQueenMoves(s3, t3, 2), 1);

    puts("4061. Minimum Queen Moves to Reach Target: OK");
    return 0;
}