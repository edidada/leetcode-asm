#include <stdbool.h>
#include "test_util.h"

bool checkGoodInteger(int n);

int main(void)
{
    CHECK_EQ_INT(checkGoodInteger(1000), 0);
    CHECK_EQ_INT(checkGoodInteger(99), 1);
    CHECK_EQ_INT(checkGoodInteger(10), 0);
    CHECK_EQ_INT(checkGoodInteger(9), 1);
    CHECK_EQ_INT(checkGoodInteger(999), 1);

    puts("3959. Check Good Integer: OK");
    return 0;
}