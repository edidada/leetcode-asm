#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

long long minEnd(int n, int x);

int main(void)
{
    CHECK_EQ_INT(minEnd(3, 4), 6);
    CHECK_EQ_INT(minEnd(2, 7), 15);
    CHECK_EQ_INT(minEnd(1, 0), 0);
    CHECK_EQ_INT(minEnd(1, 100), 100);
    CHECK_EQ_INT(minEnd(5, 0), 4);

    puts("3133. Minimum Array End: OK");
    return 0;
}
