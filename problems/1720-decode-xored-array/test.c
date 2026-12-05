#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int *decode(int *encoded, int encodedSize, int first, int *returnSize);

static void check_case(int *encoded, int n, int first, int *expected)
{
    int return_size = -1;
    int *result = decode(encoded, n, first, &return_size);
    CHECK_EQ_INT(return_size, n + 1);
    CHECK_INT_ARRAY(result, expected, n + 1);
}

int main(void)
{
    int e1[] = {1, 2, 3};
    int x1[] = {1, 0, 2, 1};
    check_case(e1, 3, 1, x1);

    int e2[] = {6, 2, 7, 3};
    int x2[] = {4, 2, 0, 7, 4};
    check_case(e2, 4, 4, x2);

    int e3[] = {0};
    int x3[] = {0, 0};
    check_case(e3, 1, 0, x3);

    int e4[] = {12, 5, 9};
    int x4[] = {7, 11, 14, 7};
    check_case(e4, 3, 7, x4);

    int e5[] = {0, 0, 0, 0};
    int x5[] = {9, 9, 9, 9, 9};
    check_case(e5, 4, 9, x5);

    puts("1720. Decode XORed Array: OK");
    return 0;
}
