#include "test_util.h"

int minDays(int *bloomDay, int bloomDaySize, int m, int k);

int main(void)
{
    int a[] = {1, 10, 3, 10, 2};
    CHECK_EQ_INT(minDays(a, 5, 3, 1), 3);
    int b[] = {1, 10, 3, 10, 2};
    CHECK_EQ_INT(minDays(b, 5, 3, 2), -1);
    int c[] = {7, 7, 7, 7, 12, 7, 7};
    CHECK_EQ_INT(minDays(c, 7, 2, 3), 12);
    int d[] = {1000000000, 1000000000};
    CHECK_EQ_INT(minDays(d, 2, 1, 1), 1000000000);
    int e[] = {1, 2, 3};
    CHECK_EQ_INT(minDays(e, 3, 2, 2), -1);
    puts("1482. Minimum Number of Days to Make m Bouquets: OK");
    return 0;
}
