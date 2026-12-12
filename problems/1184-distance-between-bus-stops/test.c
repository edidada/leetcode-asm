#include <stdbool.h>
#include "test_util.h"

int distanceBetweenBusStops(int *distance, int distanceSize, int start, int destination);

int main(void)
{
    int a[] = {1, 2, 3, 4};
    CHECK_EQ_INT(distanceBetweenBusStops(a, 4, 0, 1), 1);
    CHECK_EQ_INT(distanceBetweenBusStops(a, 4, 0, 2), 3);
    CHECK_EQ_INT(distanceBetweenBusStops(a, 4, 0, 3), 4);
    int b[] = {7, 10, 1, 12, 11, 14, 5, 4};
    CHECK_EQ_INT(distanceBetweenBusStops(b, 8, 7, 2), 21);

    puts("1184. Distance Between Bus Stops: OK");
    return 0;
}