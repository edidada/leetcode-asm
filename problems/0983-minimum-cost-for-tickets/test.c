#include "test_util.h"

int mincostTickets(int *days, int daysSize, int *costs, int costsSize);

int main(void)
{
    int d1[6] = {1, 4, 6, 7, 8, 20};
    int c1[3] = {2, 7, 15};
    CHECK_EQ_INT(mincostTickets(d1, 6, c1, 3), 11);
    int d2[12] = {1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 30, 31};
    CHECK_EQ_INT(mincostTickets(d2, 12, c1, 3), 17);
    int d3[2] = {1, 365};
    int c3[3] = {5, 20, 90};
    CHECK_EQ_INT(mincostTickets(d3, 2, c3, 3), 10);
    puts("983. Minimum Cost For Tickets: OK");
    return 0;
}