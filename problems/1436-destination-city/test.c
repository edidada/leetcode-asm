#include <stdbool.h>
#include "test_util.h"

char *destCity(char ***paths, int pathsSize, int *pathsColSize);

int main(void)
{
    char *p0[] = {"London", "New York"};
    char *p1[] = {"New York", "Lima"};
    char *p2[] = {"Lima", "Sao Paulo"};
    char **a[] = {p0, p1, p2};
    int ca[3] = {2, 2, 2};
    CHECK_STR_EQ(destCity(a, 3, ca), "Sao Paulo");

    char *q0[] = {"B", "C"};
    char *q1[] = {"D", "B"};
    char *q2[] = {"C", "A"};
    char **b[] = {q0, q1, q2};
    CHECK_STR_EQ(destCity(b, 3, ca), "A");

    puts("1436. Destination City: OK");
    return 0;
}