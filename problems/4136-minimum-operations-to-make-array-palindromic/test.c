#include <stdbool.h>
#include "test_util.h"

int minOperations(int *nums, int n);

int main(void)
{
    int a[] = {1, 2, 3, 3, 1, 4};
    CHECK_EQ_INT(minOperations(a, 6), 2);

    int b[] = {1, 2, 3, 4, 5};
    CHECK_EQ_INT(minOperations(b, 5), 2);

    int c[] = {3, 4, 3};
    CHECK_EQ_INT(minOperations(c, 3), 0);

    int d[] = {5};
    CHECK_EQ_INT(minOperations(d, 1), 0);

    int e[] = {1, 1};
    CHECK_EQ_INT(minOperations(e, 2), 0);

    int f[] = {1, 2};
    CHECK_EQ_INT(minOperations(f, 2), 1);

    int g[] = {1, 2, 3, 4};
    CHECK_EQ_INT(minOperations(g, 4), 2);

    int h[] = {1, 2, 1, 2};
    CHECK_EQ_INT(minOperations(h, 4), 1);

    int i3[] = {1, 2, 2, 3, 3, 1};
    CHECK_EQ_INT(minOperations(i3, 6), 1);

    int j[] = {1, 2, 3, 1, 2, 3};
    CHECK_EQ_INT(minOperations(j, 6), 1);

    puts("4136. Minimum Operations to Make Array Palindromic: OK");
    return 0;
}
