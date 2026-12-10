#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

bool *kidsWithCandies(int *candies, int candiesSize, int extraCandies,
                      int *returnSize);

static void check_case(int *candies, int n, int extra, bool *expected)
{
    int return_size = -1;
    bool *result = kidsWithCandies(candies, n, extra, &return_size);
    CHECK_EQ_INT(return_size, n);
    for (int i = 0; i < n; ++i)
        CHECK(result[i] == expected[i]);
}

int main(void)
{
    int a1[] = {2, 3, 5, 1, 3};
    bool e1[] = {true, true, true, false, true};
    check_case(a1, 5, 3, e1);

    int a2[] = {4, 2, 1, 1, 2};
    bool e2[] = {true, false, false, false, false};
    check_case(a2, 5, 1, e2);

    int a3[] = {12, 1, 12};
    bool e3[] = {true, false, true};
    check_case(a3, 3, 10, e3);

    int a4[] = {5};
    bool e4[] = {true};
    check_case(a4, 1, 0, e4);

    puts("1431. Kids With the Greatest Number of Candies: OK");
    return 0;
}
