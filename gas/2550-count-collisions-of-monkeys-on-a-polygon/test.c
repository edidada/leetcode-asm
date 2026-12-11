#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int monkeyMove(int n);

int main(void)
{
    CHECK_EQ_INT(monkeyMove(3), 6);
    CHECK_EQ_INT(monkeyMove(4), 14);
    CHECK_EQ_INT(monkeyMove(1), 0);
    CHECK_EQ_INT(monkeyMove(2), 2);
    CHECK_EQ_INT(monkeyMove(5), 30);

    puts("2550. Count Collisions of Monkeys on a Polygon: OK");
    return 0;
}
