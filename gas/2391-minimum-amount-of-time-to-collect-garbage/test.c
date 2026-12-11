#include <stdbool.h>
#include <stdint.h>

#include "test_util.h"

int garbageCollection(char **garbage, int garbageSize, int *travel,
                      int travelSize);

int main(void)
{
    char *g1[] = {"G", "P", "GP", "GG"};
    int t1[] = {2, 4, 3};
    CHECK_EQ_INT(garbageCollection(g1, 4, t1, 3), 21);

    char *g2[] = {"MMM", "PGM", "GP"};
    int t2[] = {3, 10};
    CHECK_EQ_INT(garbageCollection(g2, 3, t2, 2), 37);

    char *g3[] = {"G"};
    int t3[] = {0};
    CHECK_EQ_INT(garbageCollection(g3, 1, t3, 0), 1);

    char *g4[] = {"M", "P", "G"};
    int t4[] = {1, 1};
    CHECK_EQ_INT(garbageCollection(g4, 3, t4, 2), 6);

    puts("2391. Minimum Amount of Time to Collect Garbage: OK");
    return 0;
}
