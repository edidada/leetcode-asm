#include "test_util.h"

char *stoneGameIII(int *stoneValue, int stoneValueSize);

int main(void)
{
    int a[] = {1, 2, 3, 7};
    CHECK_STR_EQ(stoneGameIII(a, 4), "Bob");
    int b[] = {1, 2, 3, -9};
    CHECK_STR_EQ(stoneGameIII(b, 4), "Alice");
    int c[] = {1, 2, 3, 6};
    CHECK_STR_EQ(stoneGameIII(c, 4), "Tie");
    int d[] = {1};
    CHECK_STR_EQ(stoneGameIII(d, 1), "Alice");
    int e[] = {-1};
    CHECK_STR_EQ(stoneGameIII(e, 1), "Bob");
    puts("1406. Stone Game III: OK");
    return 0;
}
