#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int peopleAwareOfSecret(int n, int delay, int forget);

int main(void)
{
    CHECK_EQ_INT(peopleAwareOfSecret(6, 2, 4), 5);
    CHECK_EQ_INT(peopleAwareOfSecret(4, 1, 3), 6);
    CHECK_EQ_INT(peopleAwareOfSecret(1, 1, 2), 1);
    CHECK_EQ_INT(peopleAwareOfSecret(3, 2, 3), 2);
    CHECK_EQ_INT(peopleAwareOfSecret(2, 1, 1), 0);

    puts("2327. Number of People Aware of a Secret: OK");
    return 0;
}
