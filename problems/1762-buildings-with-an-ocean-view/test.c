#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int *findBuildings(int *heights, int heightsSize, int *returnSize);

static void check_case(int *heights, int n, int *expected, int expected_size)
{
    int return_size = -1;
    int *result = findBuildings(heights, n, &return_size);
    CHECK_EQ_INT(return_size, expected_size);
    CHECK_INT_ARRAY(result, expected, expected_size);
}

int main(void)
{
    int a1[] = {4, 2, 3, 1};
    int e1[] = {0, 2, 3};
    check_case(a1, 4, e1, 3);

    int a2[] = {4, 3, 2, 1};
    int e2[] = {0, 1, 2, 3};
    check_case(a2, 4, e2, 4);

    int a3[] = {1};
    int e3[] = {0};
    check_case(a3, 1, e3, 1);

    int a4[] = {2, 2, 2};
    int e4[] = {2};
    check_case(a4, 3, e4, 1);

    int a5[] = {1, 3, 2, 4};
    int e5[] = {3};
    check_case(a5, 4, e5, 1);

    check_case(NULL, 0, NULL, 0);

    puts("1762. Buildings With an Ocean View: OK");
    return 0;
}
