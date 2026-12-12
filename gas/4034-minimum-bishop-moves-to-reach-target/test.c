#include <stdbool.h>
#include "test_util.h"

int minBishopMoves(int *source, int sourceSize, int *target, int targetSize);

int main(void)
{
    int s1[2] = {0, 0}, t1[2] = {0, 0};
    CHECK_EQ_INT(minBishopMoves(s1, 2, t1, 2), 0);

    int s2[2] = {0, 0}, t2[2] = {2, 2};
    CHECK_EQ_INT(minBishopMoves(s2, 2, t2, 2), 1);

    int s3[2] = {0, 0}, t3[2] = {1, 3};
    CHECK_EQ_INT(minBishopMoves(s3, 2, t3, 2), 2);

    int s4[2] = {0, 0}, t4[2] = {1, 0};
    CHECK_EQ_INT(minBishopMoves(s4, 2, t4, 2), -1);

    int s5[2] = {3, 4}, t5[2] = {2, 5};
    CHECK_EQ_INT(minBishopMoves(s5, 2, t5, 2), 1);

    puts("4034. Minimum Bishop Moves to Reach Target: OK");
    return 0;
}