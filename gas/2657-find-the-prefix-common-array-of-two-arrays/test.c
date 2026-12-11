#include <stdbool.h>
#include <stdint.h>

#include "test_util.h"

int *findThePrefixCommonArray(int *A, int ASize, int *B, int BSize,
                              int *returnSize);

static void check_case(int *A, int *B, int n, const int *expected)
{
    int return_size = -1;
    int *result = findThePrefixCommonArray(A, n, B, n, &return_size);
    CHECK_EQ_INT(return_size, n);
    CHECK_INT_ARRAY(result, expected, n);
}

int main(void)
{
    int a1[] = {1, 3, 2, 4};
    int b1[] = {3, 1, 2, 4};
    int e1[] = {0, 2, 3, 4};
    check_case(a1, b1, 4, e1);

    int a2[] = {2, 3, 1};
    int b2[] = {3, 1, 2};
    int e2[] = {0, 1, 3};
    check_case(a2, b2, 3, e2);

    int a3[] = {1};
    int b3[] = {1};
    int e3[] = {1};
    check_case(a3, b3, 1, e3);

    int a4[] = {1, 2, 3};
    int b4[] = {1, 2, 3};
    int e4[] = {1, 2, 3};
    check_case(a4, b4, 3, e4);

    puts("2657. Find the Prefix Common Array of Two Arrays: OK");
    return 0;
}
