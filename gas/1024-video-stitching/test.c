#include "test_util.h"

int videoStitching(int **clips, int clipsSize, int *clipsColSize, int time);

int main(void)
{
    int a[6][2] = {{0, 2}, {4, 6}, {8, 10}, {1, 9}, {1, 5}, {5, 9}};
    int *p1[6] = {a[0], a[1], a[2], a[3], a[4], a[5]};
    int c[6] = {2, 2, 2, 2, 2, 2};
    CHECK_EQ_INT(videoStitching(p1, 6, c, 10), 3);

    int b[2][2] = {{0, 1}, {1, 2}};
    int *p2[2] = {b[0], b[1]};
    CHECK_EQ_INT(videoStitching(p2, 2, c, 5), -1);

    int d[16][2] = {{0, 1}, {6, 8}, {0, 2}, {5, 6}, {0, 4}, {0, 3}, {6, 7}, {1, 3},
                    {4, 7}, {1, 4}, {2, 5}, {2, 6}, {3, 4}, {4, 5}, {5, 7}, {6, 9}};
    int *p3[16];
    for (int i = 0; i < 16; ++i)
        p3[i] = d[i];
    int c16[16];
    for (int i = 0; i < 16; ++i)
        c16[i] = 2;
    CHECK_EQ_INT(videoStitching(p3, 16, c16, 9), 3);
    puts("1024. Video Stitching: OK");
    return 0;
}