#include <stdbool.h>
#include <stdint.h>

#include "test_util.h"

int latestTimeCatchTheBus(int *buses, int busesSize, int *passengers,
                          int passengersSize, int capacity);

int main(void)
{
    int b1[] = {10, 20};
    int p1[] = {2, 17, 18, 19};
    CHECK_EQ_INT(latestTimeCatchTheBus(b1, 2, p1, 4, 2), 16);

    int b2[] = {20, 30, 10};
    int p2[] = {19, 13, 26, 4, 25, 11, 21};
    CHECK_EQ_INT(latestTimeCatchTheBus(b2, 3, p2, 7, 2), 20);

    int b3[] = {10, 20};
    int p3[] = {5, 15};
    CHECK_EQ_INT(latestTimeCatchTheBus(b3, 2, p3, 2, 1), 14);

    int b4[] = {10};
    int p4[] = {5};
    CHECK_EQ_INT(latestTimeCatchTheBus(b4, 1, p4, 1, 2), 10);

    int b5[] = {30, 10};
    int p5[] = {10, 11, 12};
    CHECK_EQ_INT(latestTimeCatchTheBus(b5, 2, p5, 3, 1), 9);

    puts("2332. The Latest Time to Catch a Bus: OK");
    return 0;
}
