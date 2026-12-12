#include "test_util.h"

long long maxRunTime(int n, int *batteries, int batteriesSize);

int main(void)
{
    int b1[] = {3, 3, 3};
    CHECK_EQ_INT(maxRunTime(2, b1, 3), 4);

    int b2[] = {1, 1, 1, 1};
    CHECK_EQ_INT(maxRunTime(2, b2, 4), 2);

    int b3[] = {10};
    CHECK_EQ_INT(maxRunTime(1, b3, 1), 10);

    int b4[] = {5, 5, 5, 5};
    CHECK_EQ_INT(maxRunTime(4, b4, 4), 5);

    puts("2141. Maximum Running Time of N Computers: OK");
    return 0;
}
