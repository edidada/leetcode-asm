#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

char *concatHex36(int n);

int main(void)
{
    CHECK_STR_EQ(concatHex36(13), "A91P1");
    CHECK_STR_EQ(concatHex36(2), "48");
    CHECK_STR_EQ(concatHex36(10), "64RS");
    CHECK_STR_EQ(concatHex36(1), "11");
    CHECK_STR_EQ(concatHex36(36), "5101000");

    puts("3602. Hexadecimal and Hexatrigesimal Conversion: OK");
    return 0;
}
