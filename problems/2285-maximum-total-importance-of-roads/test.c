#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

long long maximumImportance(int n, int **roads, int roadsSize,
                            int *roadsColSize);

int main(void)
{
    int p1[][2] = {{0, 1}, {1, 2}, {2, 3}, {3, 4}};
    int *r1[] = {p1[0], p1[1], p1[2], p1[3]};
    int c1[] = {2, 2, 2, 2};
    CHECK_EQ_INT(maximumImportance(5, r1, 4, c1), 27);

    int p2[][2] = {{0, 1}};
    int *r2[] = {p2[0]};
    int c2[] = {2};
    CHECK_EQ_INT(maximumImportance(2, r2, 1, c2), 3);

    int p3[][2] = {{0, 1}, {1, 2}};
    int *r3[] = {p3[0], p3[1]};
    int c3[] = {2, 2};
    CHECK_EQ_INT(maximumImportance(3, r3, 2, c3), 9);

    int p4[][2] = {{0, 1}, {0, 2}, {0, 3}};
    int *r4[] = {p4[0], p4[1], p4[2]};
    int c4[] = {2, 2, 2};
    CHECK_EQ_INT(maximumImportance(4, r4, 3, c4), 18);

    CHECK_EQ_INT(maximumImportance(4, NULL, 0, NULL), 0);

    puts("2285. Maximum Total Importance of Roads: OK");
    return 0;
}
