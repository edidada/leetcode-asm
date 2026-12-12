#include <stdbool.h>
#include "test_util.h"

long long maxRevenue(int *positions, int n, int *revenue, int m,
                     int gap, int boost);

int main(void)
{
    int p1[] = {1, 5, 9};
    int r1[] = {2, 3, 4};
    CHECK_EQ_INT(maxRevenue(p1, 3, r1, 3, 4, 2), 10);

    int p2[] = {1, 3, 5};
    int r2[] = {2, 6, 3};
    CHECK_EQ_INT(maxRevenue(p2, 3, r2, 3, 2, 2), 12);

    int r3[] = {2, 3, 2};
    CHECK_EQ_INT(maxRevenue(p2, 3, r3, 3, 2, 2), 7);

    int p4[] = {5};
    int r4[] = {7};
    CHECK_EQ_INT(maxRevenue(p4, 1, r4, 1, 1, 3), 21);

    int p5[] = {1, 2, 10};
    int r5[] = {1, 1, 1};
    CHECK_EQ_INT(maxRevenue(p5, 3, r5, 3, 2, 5), 6);

    int p6[] = {1, 100, 200};
    int r6[] = {5, 6, 7};
    CHECK_EQ_INT(maxRevenue(p6, 3, r6, 3, 1, 2), 25);

    int p7[] = {1, 2, 3, 4, 5, 6};
    int r7[] = {10, 1, 10, 1, 10, 1};
    CHECK_EQ_INT(maxRevenue(p7, 6, r7, 6, 1, 3), 52);

    puts("4127. Maximum Billboard Revenue: OK");
    return 0;
}

