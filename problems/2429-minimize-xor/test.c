#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int minimizeXor(int num1, int num2);

int main(void)
{
    CHECK_EQ_INT(minimizeXor(3, 5), 3);
    CHECK_EQ_INT(minimizeXor(1, 12), 3);
    CHECK_EQ_INT(minimizeXor(7, 10), 6);
    CHECK_EQ_INT(minimizeXor(10, 10), 10);
    CHECK_EQ_INT(minimizeXor(0, 1), 1);

    puts("2429. Minimize XOR: OK");
    return 0;
}
