#include "test_util.h"

char *addBinary(char *a, char *b);

int main(void)
{
    CHECK_STR_EQ(addBinary("11", "1"), "100");
    CHECK_STR_EQ(addBinary("1010", "1011"), "10101");
    CHECK_STR_EQ(addBinary("0", "0"), "0");
    CHECK_STR_EQ(addBinary("1", "111"), "1000");
    CHECK_STR_EQ(addBinary("1111", "1111"), "11110");

    puts("67. Add Binary: OK");
    return 0;
}
