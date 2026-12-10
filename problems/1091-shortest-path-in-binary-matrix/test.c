#include "test_util.h"

int shortestPathBinaryMatrix(int **g, int gs, int *gcs);

int main(void)
{
    int a[2][2] = {{0, 1}, {1, 0}};
    int *p1[2] = {a[0], a[1]};
    int c2[2] = {2, 2};
    CHECK_EQ_INT(shortestPathBinaryMatrix(p1, 2, c2), 2);

    int b[3][3] = {{0, 0, 0}, {1, 1, 0}, {1, 1, 0}};
    int *p2[3] = {b[0], b[1], b[2]};
    int c3[3] = {3, 3, 3};
    CHECK_EQ_INT(shortestPathBinaryMatrix(p2, 3, c3), 4);

    int c[3][3] = {{1, 0, 0}, {1, 1, 0}, {1, 1, 0}};
    int *p3[3] = {c[0], c[1], c[2]};
    CHECK_EQ_INT(shortestPathBinaryMatrix(p3, 3, c3), -1);

    int d[1][1] = {{0}};
    int *p4[1] = {d[0]};
    int c1[1] = {1};
    CHECK_EQ_INT(shortestPathBinaryMatrix(p4, 1, c1), 1);

    int e[5][5] = {{0, 0, 0, 0, 0},
                   {1, 0, 1, 0, 0},
                   {0, 0, 1, 1, 0},
                   {0, 1, 0, 1, 0},
                   {0, 0, 0, 0, 0}};
    int *p5[5] = {e[0], e[1], e[2], e[3], e[4]};
    int c5[5] = {5, 5, 5, 5, 5};
    CHECK_EQ_INT(shortestPathBinaryMatrix(p5, 5, c5), 6);
    puts("1091. Shortest Path in Binary Matrix: OK");
    return 0;
}