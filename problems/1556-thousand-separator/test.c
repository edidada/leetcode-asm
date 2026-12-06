#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

char *thousandSeparator(int n);

int main(void)
{
    CHECK_STR_EQ(thousandSeparator(987), "987");
    CHECK_STR_EQ(thousandSeparator(1234), "1.234");
    CHECK_STR_EQ(thousandSeparator(123456789), "123.456.789");
    CHECK_STR_EQ(thousandSeparator(0), "0");
    CHECK_STR_EQ(thousandSeparator(5), "5");
    CHECK_STR_EQ(thousandSeparator(1000), "1.000");
    CHECK_STR_EQ(thousandSeparator(100), "100");
    CHECK_STR_EQ(thousandSeparator(1000000), "1.000.000");
    CHECK_STR_EQ(thousandSeparator(2147483647), "2.147.483.647");
    CHECK_STR_EQ(thousandSeparator(12), "12");
    CHECK_STR_EQ(thousandSeparator(999), "999");
    CHECK_STR_EQ(thousandSeparator(1000000000), "1.000.000.000");

    puts("1556. Thousand Separator: OK");
    return 0;
}
