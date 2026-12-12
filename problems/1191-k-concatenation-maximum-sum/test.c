#include "test_util.h"

int kConcatenationMaxSum(int *arr, int n, int k);

int main(void)
{
    int a[2] = {1, 2};
    CHECK_EQ_INT(kConcatenationMaxSum(a, 2, 3), 9);

    int b[3] = {1, -2, 1};
    CHECK_EQ_INT(kConcatenationMaxSum(b, 3, 5), 2);

    int c[2] = {-1, -2};
    CHECK_EQ_INT(kConcatenationMaxSum(c, 2, 7), 0);

    int d[3] = {1, 2, 3};
    CHECK_EQ_INT(kConcatenationMaxSum(d, 3, 3), 18);

    int e[1] = {-5};
    CHECK_EQ_INT(kConcatenationMaxSum(e, 1, 1), 0);

    int f[3] = {2, -1, 2};
    CHECK_EQ_INT(kConcatenationMaxSum(f, 3, 2), 6);
    puts("1191. K-Concatenation Maximum Sum: OK");
    return 0;
}