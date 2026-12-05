#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int maximum69Number(int num);

int main(void)
{
    CHECK_EQ_INT(maximum69Number(9669), 9969);
    CHECK_EQ_INT(maximum69Number(9996), 9999);
    CHECK_EQ_INT(maximum69Number(9999), 9999);
    CHECK_EQ_INT(maximum69Number(6), 9);
    CHECK_EQ_INT(maximum69Number(69), 99);
    CHECK_EQ_INT(maximum69Number(6666), 9666);
    CHECK_EQ_INT(maximum69Number(606), 906);
    CHECK_EQ_INT(maximum69Number(96), 99);
    CHECK_EQ_INT(maximum69Number(6660), 9660);
    CHECK_EQ_INT(maximum69Number(9), 9);

    puts("1323. Maximum 69 Number: OK");
    return 0;
}
