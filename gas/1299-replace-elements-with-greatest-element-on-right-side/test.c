#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int *replaceElements(int *arr, int arrSize, int *returnSize);

static void check_case(int *arr, int n, int *expected, int expected_size)
{
    int return_size = -1;
    int *result = replaceElements(arr, n, &return_size);
    CHECK_EQ_INT(return_size, expected_size);
    CHECK_INT_ARRAY(result, expected, expected_size);
}

int main(void)
{
    int a1[] = {17, 18, 5, 4, 6, 1};
    int e1[] = {18, 6, 6, 6, 1, -1};
    check_case(a1, 6, e1, 6);

    int a2[] = {400};
    int e2[] = {-1};
    check_case(a2, 1, e2, 1);

    int a3[] = {1, 2};
    int e3[] = {2, -1};
    check_case(a3, 2, e3, 2);

    int a4[] = {5, 4, 3, 2, 1};
    int e4[] = {4, 3, 2, 1, -1};
    check_case(a4, 5, e4, 5);

    int a5[] = {1, 1, 1};
    int e5[] = {1, 1, -1};
    check_case(a5, 3, e5, 3);

    check_case(NULL, 0, NULL, 0);

    puts("1299. Replace Elements with Greatest Element on Right Side: OK");
    return 0;
}
