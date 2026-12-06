#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

char *encode(int num);

int main(void)
{
    CHECK_STR_EQ(encode(0), "");
    CHECK_STR_EQ(encode(1), "0");
    CHECK_STR_EQ(encode(2), "1");
    CHECK_STR_EQ(encode(3), "00");
    CHECK_STR_EQ(encode(4), "01");
    CHECK_STR_EQ(encode(5), "10");
    CHECK_STR_EQ(encode(6), "11");
    CHECK_STR_EQ(encode(7), "000");
    CHECK_STR_EQ(encode(8), "001");
    CHECK_STR_EQ(encode(10), "011");
    CHECK_STR_EQ(encode(15), "0000");

    puts("1256. Encode Number: OK");
    return 0;
}
