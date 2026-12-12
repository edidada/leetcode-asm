#include <stdbool.h>
#include "test_util.h"

int countCommas(int n);

int main(void)
{
    CHECK_EQ_INT(countCommas(1002), 3);
    CHECK_EQ_INT(countCommas(998), 0);
    CHECK_EQ_INT(countCommas(999), 0);
    CHECK_EQ_INT(countCommas(999999), 999000);
    CHECK_EQ_INT(countCommas(1000000), 999002);

    puts("3870. Count Commas in Range: OK");
    return 0;
}