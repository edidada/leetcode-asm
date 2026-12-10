#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int *sumZero(int n, int *returnSize);

static void check_sum_zero(int n)
{
    int return_size = -1;
    int *result = sumZero(n, &return_size);
    CHECK_EQ_INT(return_size, n);

    long long sum = 0;
    for (int i = 0; i < n; ++i) {
        sum += result[i];
    }
    CHECK_EQ_INT(sum, 0);

    for (int i = 0; i < n; ++i) {
        for (int j = i + 1; j < n; ++j) {
            CHECK(result[i] != result[j]);
        }
    }
}

static void check_exact(int n, int *expected)
{
    int return_size = -1;
    int *result = sumZero(n, &return_size);
    CHECK_EQ_INT(return_size, n);
    CHECK_INT_ARRAY(result, expected, n);
}

int main(void)
{
    int e1[] = {0};
    check_exact(1, e1);

    int e2[] = {1, -1};
    check_exact(2, e2);

    int e3[] = {1, -1, 0};
    check_exact(3, e3);

    int e4[] = {1, -1, 2, -2};
    check_exact(4, e4);

    int e6[] = {1, -1, 2, -2, 3, -3};
    check_exact(6, e6);

    check_sum_zero(5);
    check_sum_zero(7);
    check_sum_zero(99);
    check_sum_zero(999);
    check_sum_zero(1000);

    puts("1304. Find N Unique Integers Sum up to Zero: OK");
    return 0;
}
