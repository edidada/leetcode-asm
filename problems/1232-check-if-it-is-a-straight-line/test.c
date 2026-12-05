#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

bool checkStraightLine(int **coordinates, int coordinatesSize,
                       int *coordinatesColSize);

static bool check_line(int coords[][2], int n)
{
    int *ptrs[16];
    int cols[16];
    for (int i = 0; i < n; ++i) {
        ptrs[i] = coords[i];
        cols[i] = 2;
    }
    return checkStraightLine(ptrs, n, cols);
}

int main(void)
{
    int c1[][2] = {{1, 2}, {2, 3}, {3, 4}, {4, 5}, {5, 6}, {6, 7}};
    CHECK(check_line(c1, 6));

    int c2[][2] = {{1, 1}, {2, 2}, {3, 4}, {4, 5}, {5, 6}, {7, 7}};
    CHECK(!check_line(c2, 6));

    int c3[][2] = {{0, 0}, {0, 1}, {0, -1}};
    CHECK(check_line(c3, 3));

    int c4[][2] = {{0, 0}, {1, 1}};
    CHECK(check_line(c4, 2));

    int c5[][2] = {{0, 0}, {0, 5}, {5, 0}};
    CHECK(!check_line(c5, 3));

    int c6[][2] = {{1, 2}, {2, 2}, {3, 2}};
    CHECK(check_line(c6, 3));

    int c7[][2] = {{0, 0}, {0, 0}, {1, 1}};
    CHECK(check_line(c7, 3));

    int c8[][2] = {{-3, -2}, {-1, -2}, {2, -2}, {5, -2}};
    CHECK(check_line(c8, 4));

    int c9[][2] = {{-3, -2}, {-1, 0}, {2, 3}, {5, 7}};
    CHECK(!check_line(c9, 4));

    puts("1232. Check If It Is a Straight Line: OK");
    return 0;
}
