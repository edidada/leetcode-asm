#include "test_util.h"

int minimumJumps(int *forbidden, int forbiddenSize, int a, int b, int x);

int main(void)
{
    int f1[] = {14, 4, 18, 1, 15};
    CHECK_EQ_INT(minimumJumps(f1, 5, 3, 15, 9), 3);
    int f2[] = {8, 3, 16, 6, 12, 20};
    CHECK_EQ_INT(minimumJumps(f2, 6, 15, 13, 11), -1);
    int f3[] = {1, 6, 2, 14, 5, 17, 4};
    CHECK_EQ_INT(minimumJumps(f3, 7, 16, 9, 7), 2);
    int f4[] = {3, 2, 1};
    CHECK_EQ_INT(minimumJumps(f4, 3, 1, 1, 4), -1);
    puts("1654. Minimum Jumps to Reach Home: OK");
    return 0;
}
