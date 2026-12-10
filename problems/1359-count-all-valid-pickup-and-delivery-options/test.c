#include "test_util.h"

int countOrders(int n);

int main(void)
{
    CHECK_EQ_INT(countOrders(1), 1);
    CHECK_EQ_INT(countOrders(2), 6);
    CHECK_EQ_INT(countOrders(3), 90);
    CHECK_EQ_INT(countOrders(8), 729647433);
    puts("1359. Count All Valid Pickup and Delivery Options: OK");
    return 0;
}