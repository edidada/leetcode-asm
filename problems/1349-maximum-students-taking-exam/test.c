#include "test_util.h"

int maxStudents(char **seats, int seatsSize, int *seatsColSize);

static int run(char **rows, int n, int m)
{
    int cs[16];
    for (int i = 0; i < n; i++)
        cs[i] = m;
    return maxStudents(rows, n, cs);
}

int main(void)
{
    char r1a[] = "#.##.#", r1b[] = "#.##.#", r1c[] = "#.##.#", r1d[] = "#.##.#";
    char *s1[4] = {r1a, r1b, r1c, r1d};
    CHECK_EQ_INT(run(s1, 4, 6), 8);

    char r2a[] = "...", r2b[] = "...";
    char *s2[2] = {r2a, r2b};
    CHECK_EQ_INT(run(s2, 2, 3), 4);

    char r3a[] = "...";
    char *s3[1] = {r3a};
    CHECK_EQ_INT(run(s3, 1, 3), 2);

    char r4a[] = ".#", r4b[] = ".#";
    char *s4[2] = {r4a, r4b};
    CHECK_EQ_INT(run(s4, 2, 2), 2);

    char r5a[] = "#";
    char *s5[1] = {r5a};
    CHECK_EQ_INT(run(s5, 1, 1), 0);
    puts("1349. Maximum Students Taking Exam: OK");
    return 0;
}