#include <stdbool.h>
#include "test_util.h"

long long countCommas(long long n);

int main(void)
{
    CHECK_EQ_INT(countCommas(1002), 3);
    CHECK_EQ_INT(countCommas(998), 0);
    CHECK_EQ_INT(countCommas(1000000), 999002);
    CHECK_EQ_INT(countCommas(1002003), 1003008);

    puts("3871. Count Commas in Range II: OK");
    return 0;
}