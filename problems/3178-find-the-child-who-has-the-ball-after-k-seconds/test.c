#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int numberOfChild(int n, int k);

int main(void)
{
    CHECK_EQ_INT(numberOfChild(3, 5), 1);
    CHECK_EQ_INT(numberOfChild(5, 6), 2);
    CHECK_EQ_INT(numberOfChild(4, 2), 2);
    CHECK_EQ_INT(numberOfChild(2, 1), 1);
    CHECK_EQ_INT(numberOfChild(2, 3), 1);

    puts("3178. Find the Child Who Has the Ball After K Seconds: OK");
    return 0;
}
