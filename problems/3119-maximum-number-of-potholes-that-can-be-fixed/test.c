#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int maxPotholes(char *road, int k);

int main(void)
{
    CHECK_EQ_INT(maxPotholes("..", 5), 0);
    CHECK_EQ_INT(maxPotholes("..xxxxx", 4), 3);
    CHECK_EQ_INT(maxPotholes("x.x.xxx...x", 14), 6);
    CHECK_EQ_INT(maxPotholes("xxxx", 5), 4);
    CHECK_EQ_INT(maxPotholes("xxx", 3), 2);
    CHECK_EQ_INT(maxPotholes("x", 1), 0);
    CHECK_EQ_INT(maxPotholes("x", 2), 1);

    puts("3119. Maximum Number of Potholes That Can Be Fixed: OK");
    return 0;
}
