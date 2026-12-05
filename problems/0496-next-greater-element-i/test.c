#include "leetcode.h"
#include "test_util.h"

static void check_case(int *a, int na, int *b, int nb, int *expected)
{
    int return_size = -1;
    int *result = nextGreaterElement(a, na, b, nb, &return_size);
    CHECK_EQ_INT(return_size, na);
    CHECK_INT_ARRAY(result, expected, na);
}

int main(void)
{
    int a1[] = {4, 1, 2};
    int b1[] = {1, 3, 4, 2};
    int e1[] = {-1, 3, -1};
    check_case(a1, 3, b1, 4, e1);

    int a2[] = {2, 4};
    int b2[] = {1, 2, 3, 4};
    int e2[] = {3, -1};
    check_case(a2, 2, b2, 4, e2);

    int a3[] = {1};
    int b3[] = {1};
    int e3[] = {-1};
    check_case(a3, 1, b3, 1, e3);

    int a4[] = {3, 1, 5};
    int b4[] = {5, 4, 3, 2, 1};
    int e4[] = {-1, -1, -1};
    check_case(a4, 3, b4, 5, e4);

    puts("496. Next Greater Element I: OK");
    return 0;
}
