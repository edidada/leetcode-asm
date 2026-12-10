#include "leetcode.h"
#include "test_util.h"

static void check_case(int left, int right, int *expected, int expected_n)
{
    int return_size = -1;
    int *result = selfDividingNumbers(left, right, &return_size);
    CHECK_EQ_INT(return_size, expected_n);
    CHECK_INT_ARRAY(result, expected, expected_n);
}

int main(void)
{
    int e1[] = {1, 2, 3, 4, 5, 6, 7, 8, 9, 11, 12, 15, 22};
    check_case(1, 22, e1, 13);

    int e2[] = {48, 55, 66, 77};
    check_case(47, 85, e2, 4);

    int e3[] = {128};
    check_case(128, 128, e3, 1);

    int e4[] = {10};
    check_case(10, 10, e4, 0);

    puts("728. Self Dividing Numbers: OK");
    return 0;
}
