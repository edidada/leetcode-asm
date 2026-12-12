#include <stdbool.h>
#include "test_util.h"

int scoreDifference(int *nums, int numsSize);

int main(void)
{
    int a[] = {1, 2, 3};
    CHECK_EQ_INT(scoreDifference(a, 3), 0);
    int b[] = {4, 6, 8};
    CHECK_EQ_INT(scoreDifference(b, 3), 18);
    int c[] = {2};
    CHECK_EQ_INT(scoreDifference(c, 1), 2);
    int d[] = {1, 2};
    CHECK_EQ_INT(scoreDifference(d, 2), -3);
    int e[] = {1, 1, 1, 1, 1, 1};
    CHECK_EQ_INT(scoreDifference(e, 6), -2);

    puts("3847. Find the Score Difference in a Game: OK");
    return 0;
}