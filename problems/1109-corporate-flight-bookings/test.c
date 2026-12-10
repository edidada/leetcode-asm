#include "test_util.h"

int *corpFlightBookings(int **b, int bn, int *colSize, int n, int *returnSize);

int main(void)
{
    int a[3][3] = {{1, 2, 10}, {2, 3, 20}, {2, 5, 25}};
    int *pa[3] = {a[0], a[1], a[2]};
    int c3[3] = {3, 3, 3};
    int sz = 0;
    int *r = corpFlightBookings(pa, 3, c3, 5, &sz);
    int e[5] = {10, 55, 45, 25, 25};
    CHECK_EQ_INT(sz, 5);
    CHECK_INT_ARRAY(r, e, 5);
    free(r);

    int b[1][3] = {{1, 1, 7}};
    int *pb[1] = {b[0]};
    int c1[1] = {3};
    int *r2 = corpFlightBookings(pb, 1, c1, 1, &sz);
    int e2[1] = {7};
    CHECK_EQ_INT(sz, 1);
    CHECK_INT_ARRAY(r2, e2, 1);
    free(r2);
    puts("1109. Corporate Flight Bookings: OK");
    return 0;
}