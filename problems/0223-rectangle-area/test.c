#include "leetcode.h"
#include "test_util.h"

int computeArea(int ax1, int ay1, int ax2, int ay2,
                int bx1, int by1, int bx2, int by2);

int main(void)
{
    CHECK_EQ_INT(computeArea(-3, 0, 3, 4, 0, -1, 9, 2), 45);
    CHECK_EQ_INT(computeArea(-2, -2, 2, 2, -2, -2, 2, 2), 16);

    puts("223. Rectangle Area: OK");
    return 0;
}
