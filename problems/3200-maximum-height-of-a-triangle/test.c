#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int maxHeightOfTriangle(int red, int blue);

int main(void)
{
    CHECK_EQ_INT(maxHeightOfTriangle(2, 4), 3);
    CHECK_EQ_INT(maxHeightOfTriangle(2, 1), 2);
    CHECK_EQ_INT(maxHeightOfTriangle(1, 1), 1);
    CHECK_EQ_INT(maxHeightOfTriangle(10, 1), 2);

    puts("3200. Maximum Height of a Triangle: OK");
    return 0;
}
