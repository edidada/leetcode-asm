#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

char *convertDateToBinary(char *date);

int main(void)
{
    char a[] = "2080-02-29";
    CHECK_STR_EQ(convertDateToBinary(a), "100000100000-10-11101");

    char b[] = "1900-01-01";
    CHECK_STR_EQ(convertDateToBinary(b), "11101101100-1-1");

    char c[] = "2000-01-01";
    CHECK_STR_EQ(convertDateToBinary(c), "11111010000-1-1");

    char d[] = "2026-12-08";
    CHECK_STR_EQ(convertDateToBinary(d), "11111101010-1100-1000");

    char e[] = "1999-12-31";
    CHECK_STR_EQ(convertDateToBinary(e), "11111001111-1100-11111");

    char f[] = "1970-01-01";
    CHECK_STR_EQ(convertDateToBinary(f), "11110110010-1-1");

    puts("3280. Convert Date to Binary: OK");
    return 0;
}
