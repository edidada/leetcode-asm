#include "test_util.h"

int maxBalancedShipments(int *weight, int weightSize);

int main(void)
{
    int a1[] = {2, 5, 1, 4, 3};
    CHECK_EQ_INT(maxBalancedShipments(a1, 5), 2);

    int a2[] = {2, 3, 4, 3, 4};
    CHECK_EQ_INT(maxBalancedShipments(a2, 5), 1);

    int a3[] = {1, 2};
    CHECK_EQ_INT(maxBalancedShipments(a3, 2), 0);

    puts("3638. Maximum Balanced Shipments: OK");
    return 0;
}
