#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int digArtifacts(int n, int **artifacts, int artifactsSize,
                 int *artifactsColSize, int **dig, int digSize,
                 int *digColSize);

int main(void)
{
    int a1[] = {0, 0, 0, 0};
    int a2[] = {0, 1, 1, 1};
    int *artifacts1[] = {a1, a2};
    int acol1[] = {4, 4};

    int d1[] = {0, 0};
    int d2[] = {0, 1};
    int *dig1[] = {d1, d2};
    int dcol1[] = {2, 2};
    CHECK_EQ_INT(digArtifacts(2, artifacts1, 2, acol1, dig1, 2, dcol1), 1);

    int d3[] = {1, 0};
    int d4[] = {1, 1};
    int *dig2[] = {d1, d2, d3, d4};
    int dcol2[] = {2, 2, 2, 2};
    CHECK_EQ_INT(digArtifacts(2, artifacts1, 2, acol1, dig2, 4, dcol2), 2);

    int b1[] = {0, 0, 2, 2};
    int b2[] = {0, 0, 1, 1};
    int *artifacts2[] = {b1, b2};
    int acol2[] = {4, 4};
    int *dig3[] = {d1, d2, d3, d4};
    CHECK_EQ_INT(digArtifacts(3, artifacts2, 2, acol2, dig3, 4, dcol2), 1);

    puts("2201. Count Artifacts That Can Be Extracted: OK");
    return 0;
}
