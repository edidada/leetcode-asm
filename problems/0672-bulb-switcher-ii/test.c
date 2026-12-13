#include <stdio.h>
#include "leetcode.h"
#include "test_util.h"

int main(void) {
    CHECK_EQ_INT(flipLights(1, 1), 2);
    CHECK_EQ_INT(flipLights(2, 1), 3);
    CHECK_EQ_INT(flipLights(3, 1), 4);
    CHECK_EQ_INT(flipLights(3, 2), 7);
    CHECK_EQ_INT(flipLights(4, 3), 8);
    CHECK_EQ_INT(flipLights(5, 0), 1);
    CHECK_EQ_INT(flipLights(2, 2), 4);
    puts("672. Bulb Switcher II: OK");
    return 0;
}