#include "leetcode.h"
#include "test_util.h"

static void check_case(int *digits, int n, int *expected, int expected_n)
{
    int return_size = -1;
    int *result = plusOne(digits, n, &return_size);
    CHECK_EQ_INT(return_size, expected_n);
    CHECK_INT_ARRAY(result, expected, expected_n);
}

int main(void)
{
    int a1[] = {1, 2, 3};
    int e1[] = {1, 2, 4};
    check_case(a1, 3, e1, 3);

    int a2[] = {4, 3, 2, 1};
    int e2[] = {4, 3, 2, 2};
    check_case(a2, 4, e2, 4);

    int a3[] = {9};
    int e3[] = {1, 0};
    check_case(a3, 1, e3, 2);

    int a4[] = {9, 9, 9, 9};
    int e4[] = {1, 0, 0, 0, 0};
    check_case(a4, 4, e4, 5);

    int a5[] = {0};
    int e5[] = {1};
    check_case(a5, 1, e5, 1);

    int a6[] = {8, 9, 9};
    int e6[] = {9, 0, 0};
    check_case(a6, 3, e6, 3);

    int a7[100];
    int e7[101];
    for (int i = 0; i < 100; ++i) {
        a7[i] = 9;
    }
    e7[0] = 1;
    for (int i = 1; i <= 100; ++i) {
        e7[i] = 0;
    }
    check_case(a7, 100, e7, 101);

    puts("66. Plus One: OK");
    return 0;
}
