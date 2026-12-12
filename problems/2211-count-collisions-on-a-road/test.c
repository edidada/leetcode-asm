#include "test_util.h"

int countCollisions(char *directions);

int main(void)
{
    CHECK_EQ_INT(countCollisions("RLRSLL"), 5);
    CHECK_EQ_INT(countCollisions("LLRR"), 0);
    CHECK_EQ_INT(countCollisions("SSRSSRLLRSLLRSRSSRLRRRRLLRRLSSRR"), 20);
    puts("2211. Count Collisions on a Road: OK");
    return 0;
}
