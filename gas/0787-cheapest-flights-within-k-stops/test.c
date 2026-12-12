#include <stdbool.h>
#include "test_util.h"

int findCheapestPrice(int n, int **flights, int flightsSize, int *flightsColSize,
                      int src, int dst, int k);

int main(void)
{
    int f1[3] = {0, 1, 100};
    int f2[3] = {1, 2, 100};
    int f3[3] = {0, 2, 500};
    int *fl[3] = {f1, f2, f3};
    int cs[1] = {3};
    CHECK_EQ_INT(findCheapestPrice(3, fl, 3, cs, 0, 2, 1), 200);
    CHECK_EQ_INT(findCheapestPrice(3, fl, 3, cs, 0, 2, 0), 500);
    puts("787. Cheapest Flights Within K Stops: OK");
    return 0;
}