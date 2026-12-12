#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int generateKey(int num1, int num2, int num3);

int main(void)
{
    CHECK_EQ_INT(generateKey(1, 10, 1000), 0);
    CHECK_EQ_INT(generateKey(987, 879, 798), 777);
    CHECK_EQ_INT(generateKey(1, 2, 3), 1);

    puts("3270. Find the Key of the Numbers: OK");
    return 0;
}
