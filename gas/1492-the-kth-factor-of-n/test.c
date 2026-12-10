#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int kthFactor(int n, int k);

int main(void)
{
    CHECK_EQ_INT(kthFactor(12, 3), 3);
    CHECK_EQ_INT(kthFactor(7, 2), 7);
    CHECK_EQ_INT(kthFactor(4, 4), -1);
    CHECK_EQ_INT(kthFactor(1, 1), 1);
    CHECK_EQ_INT(kthFactor(1000, 1), 1);
    CHECK_EQ_INT(kthFactor(1000, 16), 1000);
    CHECK_EQ_INT(kthFactor(1000, 17), -1);

    puts("1492. The kth Factor of n: OK");
    return 0;
}
