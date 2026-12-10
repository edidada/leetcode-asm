#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int minimumTeachings(int n, int **languages, int languagesSize,
                     int *languagesColSize, int **friendships,
                     int friendshipsSize, int *friendshipsColSize);

int main(void)
{
    int p0[] = {1};
    int p1[] = {2};
    int p2[] = {1, 2};
    int *lang1[] = {p0, p1, p2};
    int lc1[] = {1, 1, 2};
    int f1[] = {1, 2};
    int *fr1[] = {f1};
    int fc1[] = {2};
    CHECK_EQ_INT(minimumTeachings(2, lang1, 3, lc1, fr1, 1, fc1), 1);

    int q0[] = {2};
    int q1[] = {1, 3};
    int q2[] = {1, 2};
    int q3[] = {3};
    int *lang2[] = {q0, q1, q2, q3};
    int lc2[] = {1, 2, 2, 1};
    int g1[] = {1, 4};
    int g2[] = {1, 2};
    int g3[] = {3, 4};
    int *fr2[] = {g1, g2, g3};
    int fc2[] = {2, 2, 2};
    CHECK_EQ_INT(minimumTeachings(3, lang2, 4, lc2, fr2, 3, fc2), 2);

    int r0[] = {1, 2};
    int r1[] = {2, 3};
    int *lang3[] = {r0, r1};
    int lc3[] = {2, 2};
    int h1[] = {1, 2};
    int *fr3[] = {h1};
    int fc3[] = {2};
    CHECK_EQ_INT(minimumTeachings(3, lang3, 2, lc3, fr3, 1, fc3), 0);

    puts("1733. Minimum Number of People to Teach: OK");
    return 0;
}
