#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int minimumBoxes(int n);

int main(void)
{
    CHECK_EQ_INT(minimumBoxes(3), 3);
    CHECK_EQ_INT(minimumBoxes(4), 3);
    CHECK_EQ_INT(minimumBoxes(10), 6);
    CHECK_EQ_INT(minimumBoxes(9), 6);
    CHECK_EQ_INT(minimumBoxes(1), 1);
    CHECK_EQ_INT(minimumBoxes(20), 10);

    puts("1739. Building Boxes: OK");
    return 0;
}
