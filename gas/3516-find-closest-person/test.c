#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int findClosest(int x, int y, int z);

int main(void)
{
    CHECK_EQ_INT(findClosest(2, 7, 4), 1);
    CHECK_EQ_INT(findClosest(2, 5, 6), 2);
    CHECK_EQ_INT(findClosest(1, 5, 3), 0);
    CHECK_EQ_INT(findClosest(5, 3, 4), 0);
    CHECK_EQ_INT(findClosest(10, 0, 5), 0);
    CHECK_EQ_INT(findClosest(0, 3, 7), 2);

    puts("3516. Find Closest Person: OK");
    return 0;
}
