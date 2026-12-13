#include "test_util.h"

int countArrangement(int n);

int main(void)
{
    CHECK_EQ_INT(countArrangement(1), 1);
    CHECK_EQ_INT(countArrangement(2), 2);
    CHECK_EQ_INT(countArrangement(3), 3);
    CHECK_EQ_INT(countArrangement(4), 8);
    CHECK_EQ_INT(countArrangement(5), 10);

    puts("526. Beautiful Arrangement: OK");
    return 0;
}