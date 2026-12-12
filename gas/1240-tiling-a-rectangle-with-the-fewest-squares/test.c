#include "test_util.h"

int tilingRectangle(int n, int m);

int main(void)
{
    CHECK_EQ_INT(tilingRectangle(2, 3), 3);
    CHECK_EQ_INT(tilingRectangle(5, 8), 5);
    CHECK_EQ_INT(tilingRectangle(11, 13), 6);
    CHECK_EQ_INT(tilingRectangle(1, 1), 1);
    CHECK_EQ_INT(tilingRectangle(13, 13), 1);
    CHECK_EQ_INT(tilingRectangle(4, 6), 3);
    puts("1240. Tiling a Rectangle with the Fewest Squares: OK");
    return 0;
}