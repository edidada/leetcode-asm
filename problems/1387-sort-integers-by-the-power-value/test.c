#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int getKth(int lo, int hi, int k);

int main(void)
{
    CHECK_EQ_INT(getKth(12, 15, 2), 13);
    CHECK_EQ_INT(getKth(7, 11, 4), 7);
    CHECK_EQ_INT(getKth(10, 20, 5), 13);
    CHECK_EQ_INT(getKth(1, 1, 1), 1);
    CHECK_EQ_INT(getKth(1, 2, 1), 1);
    CHECK_EQ_INT(getKth(1, 2, 2), 2);
    CHECK_EQ_INT(getKth(1, 10, 10), 9);

    puts("1387. Sort Integers by The Power Value: OK");
    return 0;
}
