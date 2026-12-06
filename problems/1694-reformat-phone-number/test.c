#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

char *reformatNumber(char *number);

int main(void)
{
    CHECK_STR_EQ(reformatNumber("1-23-45 6"), "123-456");
    CHECK_STR_EQ(reformatNumber("123 4-567"), "123-45-67");
    CHECK_STR_EQ(reformatNumber("123 4-5678"), "123-456-78");
    CHECK_STR_EQ(reformatNumber("12"), "12");
    CHECK_STR_EQ(reformatNumber("1"), "1");
    CHECK_STR_EQ(reformatNumber("1234"), "12-34");
    CHECK_STR_EQ(reformatNumber("1234567"), "123-45-67");
    CHECK_STR_EQ(reformatNumber("123456"), "123-456");
    CHECK_STR_EQ(reformatNumber("12345678"), "123-456-78");
    CHECK_STR_EQ(reformatNumber("123456789"), "123-456-789");
    CHECK_STR_EQ(reformatNumber("---"), "");
    CHECK_STR_EQ(reformatNumber("1 2 3"), "123");
    CHECK_STR_EQ(reformatNumber("--17-5 229 35-39475 "), "175-229-353-94-75");

    puts("1694. Reformat Phone Number: OK");
    return 0;
}
