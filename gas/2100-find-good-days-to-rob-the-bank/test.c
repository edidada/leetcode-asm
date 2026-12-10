#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int *goodDaysToRobBank(int *security, int securitySize, int time,
                       int *returnSize);

static void check_case(int *security, int n, int time, int *expected, int m)
{
    int return_size = -1;
    int *result = goodDaysToRobBank(security, n, time, &return_size);
    CHECK_EQ_INT(return_size, m);
    CHECK_INT_ARRAY(result, expected, m);
}

int main(void)
{
    int a1[] = {5, 3, 3, 3, 5, 6, 2};
    int e1[] = {2, 3};
    check_case(a1, 7, 2, e1, 2);

    int a2[] = {1, 1, 1, 1, 1};
    int e2[] = {0, 1, 2, 3, 4};
    check_case(a2, 5, 0, e2, 5);

    int a3[] = {1, 2, 3, 4, 5, 6};
    check_case(a3, 6, 2, NULL, 0);

    int a4[] = {1};
    int e4[] = {0};
    check_case(a4, 1, 0, e4, 1);

    int a5[] = {4, 3, 2, 2, 3, 4};
    int e5[] = {2, 3};
    check_case(a5, 6, 1, e5, 2);

    puts("2100. Find Good Days to Rob the Bank: OK");
    return 0;
}
