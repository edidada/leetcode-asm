#include "test_util.h"

int binaryGap(int n);

int main(void)
{
    CHECK_EQ_INT(binaryGap(22), 2);
    CHECK_EQ_INT(binaryGap(8), 0);
    CHECK_EQ_INT(binaryGap(5), 2);
    CHECK_EQ_INT(binaryGap(1), 0);
    CHECK_EQ_INT(binaryGap(6), 1);

    puts("868. Binary Gap: OK");
    return 0;
}
