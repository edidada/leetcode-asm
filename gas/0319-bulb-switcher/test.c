#include "test_util.h"

int bulbSwitch(int n);

int main(void)
{
    CHECK_EQ_INT(bulbSwitch(0), 0);
    CHECK_EQ_INT(bulbSwitch(1), 1);
    CHECK_EQ_INT(bulbSwitch(3), 1);
    CHECK_EQ_INT(bulbSwitch(4), 2);
    CHECK_EQ_INT(bulbSwitch(15), 3);
    CHECK_EQ_INT(bulbSwitch(99999999), 9999);

    puts("319. Bulb Switcher: OK");
    return 0;
}