#include <stdbool.h>
#include "test_util.h"

int mirrorDistance(int n);

int main(void)
{
    CHECK_EQ_INT(mirrorDistance(25), 27);
    CHECK_EQ_INT(mirrorDistance(10), 9);
    CHECK_EQ_INT(mirrorDistance(7), 0);
    CHECK_EQ_INT(mirrorDistance(100), 99);
    CHECK_EQ_INT(mirrorDistance(123), 198);

    puts("3783. Mirror Distance of an Integer: OK");
    return 0;
}