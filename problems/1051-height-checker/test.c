#include "test_util.h"

int heightChecker(int *heights, int heightsSize);

int main(void)
{
    int a1[] = {1, 1, 4, 2, 1, 3};
    CHECK_EQ_INT(heightChecker(a1, 6), 3);

    int a2[] = {5, 1, 2, 3, 4};
    CHECK_EQ_INT(heightChecker(a2, 5), 5);

    int a3[] = {1, 2, 3, 4, 5};
    CHECK_EQ_INT(heightChecker(a3, 5), 0);

    int a4[] = {1, 1, 1, 1};
    CHECK_EQ_INT(heightChecker(a4, 4), 0);

    puts("1051. Height Checker: OK");
    return 0;
}
