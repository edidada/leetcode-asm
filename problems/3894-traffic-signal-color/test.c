#include <stdbool.h>
#include "test_util.h"

char *trafficSignal(int timer);

int main(void)
{
    CHECK_STR_EQ(trafficSignal(0), "Green");
    CHECK_STR_EQ(trafficSignal(30), "Orange");
    CHECK_STR_EQ(trafficSignal(60), "Red");
    CHECK_STR_EQ(trafficSignal(90), "Red");
    CHECK_STR_EQ(trafficSignal(31), "Red");
    CHECK_STR_EQ(trafficSignal(29), "Invalid");
    CHECK_STR_EQ(trafficSignal(91), "Invalid");

    puts("3894. Traffic Signal Color: OK");
    return 0;
}