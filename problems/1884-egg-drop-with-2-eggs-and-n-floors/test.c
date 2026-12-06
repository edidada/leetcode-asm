#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int twoEggDrop(int n);

int main(void)
{
    CHECK_EQ_INT(twoEggDrop(1), 1);
    CHECK_EQ_INT(twoEggDrop(2), 2);
    CHECK_EQ_INT(twoEggDrop(3), 2);
    CHECK_EQ_INT(twoEggDrop(4), 3);
    CHECK_EQ_INT(twoEggDrop(10), 4);
    CHECK_EQ_INT(twoEggDrop(100), 14);

    puts("1884. Egg Drop With 2 Eggs and N Floors: OK");
    return 0;
}
