#include "test_util.h"

long long calculateScore(char **instructions, int n, int *values);

int main(void)
{
    static char *i1[] = {(char *)"jump", (char *)"add", (char *)"add",
                         (char *)"jump", (char *)"add", (char *)"jump"};
    static int v1[] = {2, 1, 3, 1, -2, -3};
    static char *i2[] = {(char *)"jump", (char *)"add", (char *)"add"};
    static int v2[] = {3, 1, 1};
    static char *i3[] = {(char *)"jump"};
    static int v3[] = {0};
    static char *i4[] = {(char *)"add", (char *)"add"};
    static int v4[] = {100000, 100000};

    CHECK(calculateScore(i1, 6, v1) == 1);
    CHECK(calculateScore(i2, 3, v2) == 0);
    CHECK(calculateScore(i3, 1, v3) == 0);
    CHECK(calculateScore(i4, 2, v4) == 200000);

    puts("3522. Calculate Score After Performing Instructions: OK");
    return 0;
}
