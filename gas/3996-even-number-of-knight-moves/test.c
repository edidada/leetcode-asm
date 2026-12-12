#include <stdbool.h>
#include "test_util.h"

bool canReach(int *start, int startSize, int *target, int targetSize);

int main(void)
{
    int s1[2] = {1, 1}, t1[2] = {2, 2};
    CHECK(canReach(s1, 2, t1, 2) == true);

    int s2[2] = {4, 5}, t2[2] = {6, 6};
    CHECK(canReach(s2, 2, t2, 2) == false);

    int s3[2] = {0, 0}, t3[2] = {0, 0};
    CHECK(canReach(s3, 2, t3, 2) == true);

    int s4[2] = {0, 0}, t4[2] = {7, 7};
    CHECK(canReach(s4, 2, t4, 2) == true);

    int s5[2] = {0, 0}, t5[2] = {7, 0};
    CHECK(canReach(s5, 2, t5, 2) == false);

    puts("3996. Even Number of Knight Moves: OK");
    return 0;
}