#include "test_util.h"

int minMovesToCaptureTheQueen(int a, int b, int c, int d, int e, int f);

int main(void)
{
    CHECK_EQ_INT(minMovesToCaptureTheQueen(1, 1, 8, 8, 2, 3), 2);
    CHECK_EQ_INT(minMovesToCaptureTheQueen(5, 3, 3, 4, 5, 2), 1);
    CHECK_EQ_INT(minMovesToCaptureTheQueen(4, 3, 3, 4, 5, 2), 2);
    CHECK_EQ_INT(minMovesToCaptureTheQueen(1, 1, 1, 2, 1, 3), 2);
    CHECK_EQ_INT(minMovesToCaptureTheQueen(8, 1, 2, 2, 1, 1), 1);

    puts("3001. Minimum Moves to Capture The Queen: OK");
    return 0;
}
