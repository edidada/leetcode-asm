#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int maxBuilding(int n, int **restrictions, int restrictionsSize,
                int *restrictionsColSize);

int main(void)
{
    int r1[] = {2, 1};
    int r2[] = {4, 1};
    int *rs1[] = {r1, r2};
    int c1[] = {2, 2};
    CHECK_EQ_INT(maxBuilding(5, rs1, 2, c1), 2);

    int c2[] = {2};
    CHECK_EQ_INT(maxBuilding(6, NULL, 0, c2), 5);

    int s1[] = {5, 3};
    int s2[] = {2, 5};
    int s3[] = {7, 4};
    int s4[] = {10, 3};
    int *rs2[] = {s1, s2, s3, s4};
    int c3[] = {2, 2, 2, 2};
    CHECK_EQ_INT(maxBuilding(10, rs2, 4, c3), 5);

    CHECK_EQ_INT(maxBuilding(2, NULL, 0, c2), 1);

    int t1[] = {1, 0};
    int *rs3[] = {t1};
    int c4[] = {2};
    CHECK_EQ_INT(maxBuilding(4, rs3, 1, c4), 3);

    puts("1840. Maximum Building Height: OK");
    return 0;
}
