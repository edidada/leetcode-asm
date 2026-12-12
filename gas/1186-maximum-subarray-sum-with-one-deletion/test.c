#include "test_util.h"

int maximumSum(int *arr, int n);

int main(void)
{
    int a[4] = {1, -2, 0, 3};
    CHECK_EQ_INT(maximumSum(a, 4), 4);

    int b[4] = {1, -2, -2, 3};
    CHECK_EQ_INT(maximumSum(b, 4), 3);

    int c[4] = {-1, -1, -1, -1};
    CHECK_EQ_INT(maximumSum(c, 4), -1);

    int d[1] = {5};
    CHECK_EQ_INT(maximumSum(d, 1), 5);

    int e[5] = {2, 1, -2, -5, -2};
    CHECK_EQ_INT(maximumSum(e, 5), 3);
    puts("1186. Maximum Subarray Sum with One Deletion: OK");
    return 0;
}