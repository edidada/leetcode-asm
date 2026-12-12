#include "leetcode.h"
#include "test_util.h"

int canCompleteCircuit(int *gas, int gasSize, int *cost, int costSize);

int main(void)
{
    int gas1[] = {1, 2, 3, 4, 5};
    int cost1[] = {3, 4, 5, 1, 2};
    CHECK_EQ_INT(canCompleteCircuit(gas1, 5, cost1, 5), 3);

    int gas2[] = {2, 3, 4};
    int cost2[] = {3, 4, 3};
    CHECK_EQ_INT(canCompleteCircuit(gas2, 3, cost2, 3), -1);

    int gas3[] = {5};
    int cost3[] = {4};
    CHECK_EQ_INT(canCompleteCircuit(gas3, 1, cost3, 1), 0);

    puts("134. Gas Station: OK");
    return 0;
}