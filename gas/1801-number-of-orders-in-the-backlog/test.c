#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int getNumberOfBacklogOrders(int **orders, int ordersSize, int *ordersColSize);

int main(void)
{
    int o10[] = {10, 5, 0};
    int o11[] = {15, 2, 1};
    int o12[] = {25, 1, 1};
    int o13[] = {30, 4, 0};
    int *orders1[] = {o10, o11, o12, o13};
    int cols1[] = {3, 3, 3, 3};
    CHECK_EQ_INT(getNumberOfBacklogOrders(orders1, 4, cols1), 6);

    int o20[] = {7, 1000000000, 1};
    int o21[] = {15, 3, 0};
    int o22[] = {5, 999999995, 0};
    int o23[] = {5, 1, 1};
    int *orders2[] = {o20, o21, o22, o23};
    int cols2[] = {3, 3, 3, 3};
    CHECK_EQ_INT(getNumberOfBacklogOrders(orders2, 4, cols2), 999999984);

    int o30[] = {1, 1, 0};
    int *orders3[] = {o30};
    int cols3[] = {3};
    CHECK_EQ_INT(getNumberOfBacklogOrders(orders3, 1, cols3), 1);

    int o40[] = {1, 1, 1};
    int *orders4[] = {o40};
    int cols4[] = {3};
    CHECK_EQ_INT(getNumberOfBacklogOrders(orders4, 1, cols4), 1);

    int o50[] = {1, 1, 1};
    int o51[] = {1, 1, 0};
    int *orders5[] = {o50, o51};
    int cols5[] = {3, 3};
    CHECK_EQ_INT(getNumberOfBacklogOrders(orders5, 2, cols5), 0);

    puts("1801. Number of Orders in the Backlog: OK");
    return 0;
}
