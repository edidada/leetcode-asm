#include <stdbool.h>
#include "test_util.h"

int countMonobit(int n);

int main(void)
{
    CHECK_EQ_INT(countMonobit(1), 2);
    CHECK_EQ_INT(countMonobit(0), 1);
    CHECK_EQ_INT(countMonobit(2), 2);
    CHECK_EQ_INT(countMonobit(7), 4);
    CHECK_EQ_INT(countMonobit(100), 7);

    puts("3827. Count Monobit Integers: OK");
    return 0;
}