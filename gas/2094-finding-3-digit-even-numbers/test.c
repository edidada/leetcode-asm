#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int *findEvenNumbers(int *digits, int digitsSize, int *returnSize);

static void check_case(int *digits, int n, int *expected, int expected_size)
{
    int return_size = -1;
    int *result = findEvenNumbers(digits, n, &return_size);
    CHECK_EQ_INT(return_size, expected_size);
    CHECK_INT_ARRAY(result, expected, expected_size);
}

int main(void)
{
    int a1[] = {1, 2, 3};
    int e1[] = {132, 312};
    check_case(a1, 3, e1, 2);

    int a2[] = {2, 2, 8, 8, 2};
    int e2[] = {222, 228, 282, 288, 822, 828, 882};
    check_case(a2, 5, e2, 7);

    int a3[] = {0, 2, 0, 0};
    int e3[] = {200};
    check_case(a3, 4, e3, 1);

    int a4[] = {0, 0, 0};
    check_case(a4, 3, NULL, 0);

    int a5[] = {2, 2, 2};
    int e5[] = {222};
    check_case(a5, 3, e5, 1);

    int a6[] = {1, 3, 5};
    check_case(a6, 3, NULL, 0);

    puts("2094. Finding 3-Digit Even Numbers: OK");
    return 0;
}
