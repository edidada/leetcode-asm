#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

char *removeDigit(char *number, char digit);

int main(void)
{
    char n1[] = "1231";
    CHECK_STR_EQ(removeDigit(n1, '1'), "231");

    char n2[] = "551";
    CHECK_STR_EQ(removeDigit(n2, '5'), "51");

    char n3[] = "123";
    CHECK_STR_EQ(removeDigit(n3, '3'), "12");

    char n4[] = "3121";
    CHECK_STR_EQ(removeDigit(n4, '1'), "321");

    char n5[] = "10";
    CHECK_STR_EQ(removeDigit(n5, '1'), "0");

    char n6[] = "111";
    CHECK_STR_EQ(removeDigit(n6, '1'), "11");

    char n7[] = "7542351161";
    CHECK_STR_EQ(removeDigit(n7, '1'), "754235161");

    puts("2259. Remove Digit From Number to Maximize Result: OK");
    return 0;
}
