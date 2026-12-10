#include <stdbool.h>
#include <stdint.h>

#include "test_util.h"

int maximumPopulation(int **logs, int logsSize, int *logsColSize);

int main(void)
{
    int l1[] = {1993, 1999};
    int l2[] = {2000, 2010};
    int *logs1[] = {l1, l2};
    int cols1[] = {2, 2};
    CHECK_EQ_INT(maximumPopulation(logs1, 2, cols1), 1993);

    int m1[] = {1950, 1961};
    int m2[] = {1960, 1971};
    int m3[] = {1970, 1981};
    int *logs2[] = {m1, m2, m3};
    int cols2[] = {2, 2, 2};
    CHECK_EQ_INT(maximumPopulation(logs2, 3, cols2), 1960);

    int n1[] = {2033, 2034};
    int n2[] = {2039, 2049};
    int *logs3[] = {n1, n2};
    int cols3[] = {2, 2};
    CHECK_EQ_INT(maximumPopulation(logs3, 2, cols3), 2033);

    int o1[] = {1993, 1999};
    int *logs4[] = {o1};
    int cols4[] = {2};
    CHECK_EQ_INT(maximumPopulation(logs4, 1, cols4), 1993);

    int p1[] = {1950, 2050};
    int *logs5[] = {p1};
    int cols5[] = {2};
    CHECK_EQ_INT(maximumPopulation(logs5, 1, cols5), 1950);

    int q1[] = {2000, 2010};
    int q2[] = {1990, 2000};
    int *logs6[] = {q1, q2};
    int cols6[] = {2, 2};
    CHECK_EQ_INT(maximumPopulation(logs6, 2, cols6), 1990);

    int r1[] = {1980, 1990};
    int r2[] = {1985, 1995};
    int r3[] = {1990, 2000};
    int *logs7[] = {r1, r2, r3};
    int cols7[] = {2, 2, 2};
    CHECK_EQ_INT(maximumPopulation(logs7, 3, cols7), 1985);

    int s1[] = {2020, 2030};
    int s2[] = {2020, 2025};
    int s3[] = {2020, 2040};
    int *logs8[] = {s1, s2, s3};
    int cols8[] = {2, 2, 2};
    CHECK_EQ_INT(maximumPopulation(logs8, 3, cols8), 2020);

    puts("1854. Maximum Population Year: OK");
    return 0;
}
