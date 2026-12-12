#include "test_util.h"

int shipWithinDays(int *weights, int weightsSize, int days);

int main(void)
{
    int a[10] = {1, 2, 3, 4, 5, 6, 7, 8, 9, 10};
    CHECK_EQ_INT(shipWithinDays(a, 10, 5), 15);
    int b[6] = {3, 2, 2, 4, 1, 4};
    CHECK_EQ_INT(shipWithinDays(b, 6, 3), 6);
    int c[4] = {1, 2, 3, 1};
    CHECK_EQ_INT(shipWithinDays(c, 4, 3), 3);
    puts("1011. Capacity To Ship Packages Within D Days: OK");
    return 0;
}