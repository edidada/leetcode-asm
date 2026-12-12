#include "test_util.h"

int maxJumps(int *arr, int arrSize, int d);

int main(void)
{
    int a[] = {6, 4, 14, 6, 8, 13, 9, 7, 10, 6, 12};
    CHECK_EQ_INT(maxJumps(a, 11, 2), 4);
    int b[] = {3, 3, 3, 3, 3};
    CHECK_EQ_INT(maxJumps(b, 5, 3), 1);
    int c[] = {7, 6, 5, 4, 3, 2, 1};
    CHECK_EQ_INT(maxJumps(c, 7, 1), 7);
    int d[] = {1};
    CHECK_EQ_INT(maxJumps(d, 1, 1), 1);
    puts("1340. Jump Game V: OK");
    return 0;
}