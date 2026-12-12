#include <stdbool.h>
#include "test_util.h"

int *simulateArray(int *nums, int n, int k, int *returnSize);

static void check(int *nums, int n, int k, const int *expect)
{
    int size = -1;
    int *got = simulateArray(nums, n, k, &size);
    CHECK_EQ_INT(size, n);
    for (int i = 0; i < n; i++) {
        CHECK_EQ_INT(got[i], expect[i]);
    }
}

int main(void)
{
    int a[] = {3, 1, 2, 4, 2};
    int ea[] = {3, 0, 2, 5, 2};
    check(a, 5, 1, ea);

    int b[] = {1, 1, 2, 2};
    int eb[] = {-1, -1, 2, 2};
    check(b, 4, 2, eb);

    int b2[] = {1, 1, 2, 2};
    int eb2[] = {-2, -2, 2, 2};
    check(b2, 4, 3, eb2);

    int c[] = {5, 5};
    int ec[] = {4, 5};
    check(c, 2, 1, ec);

    int d[] = {7, 3, 9};
    int ed[] = {7, 3, 9};
    check(d, 3, 0, ed);

    int e[] = {1, 2, 3, 4};
    int ee[] = {0, 2, 3, 5};
    check(e, 4, 1, ee);

    puts("4134. K-Step Array Simulation: OK");
    return 0;
}
