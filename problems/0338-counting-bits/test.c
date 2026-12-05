#include "leetcode.h"
#include "test_util.h"

static void check_case(int n, int *expected)
{
    int return_size = -1;
    int *result = countBits(n, &return_size);
    CHECK_EQ_INT(return_size, n + 1);
    CHECK_INT_ARRAY(result, expected, n + 1);
}

int main(void)
{
    int e1[] = {0, 1, 1};
    check_case(2, e1);

    int e2[] = {0, 1, 1, 2, 1, 2};
    check_case(5, e2);

    int e3[] = {0};
    check_case(0, e3);

    int e4[] = {0, 1};
    check_case(1, e4);

    int e5[] = {0, 1, 1, 2, 1, 2, 2, 3, 1};
    check_case(8, e5);

    puts("338. Counting Bits: OK");
    return 0;
}
