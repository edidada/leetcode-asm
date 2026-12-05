#include "leetcode.h"
#include "test_util.h"

static void check_case(int *nums, int n, int *expected)
{
    int return_size = -1;
    int *result = getConcatenation(nums, n, &return_size);
    CHECK_EQ_INT(return_size, 2 * n);
    CHECK_INT_ARRAY(result, expected, 2 * n);
}

int main(void)
{
    int a1[] = {1, 2, 1};
    int e1[] = {1, 2, 1, 1, 2, 1};
    check_case(a1, 3, e1);

    int a2[] = {1, 3, 2, 1};
    int e2[] = {1, 3, 2, 1, 1, 3, 2, 1};
    check_case(a2, 4, e2);

    int a3[] = {0};
    int e3[] = {0, 0};
    check_case(a3, 1, e3);

    int a4[] = {5, 6};
    int e4[] = {5, 6, 5, 6};
    check_case(a4, 2, e4);

    puts("1929. Concatenation of Array: OK");
    return 0;
}
