#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int numberOfAlternatingGroups(int *colors, int colorsSize);

int main(void)
{
    int a1[] = {1, 1, 1};
    CHECK_EQ_INT(numberOfAlternatingGroups(a1, 3), 0);

    int a2[] = {0, 1, 0, 0, 1};
    CHECK_EQ_INT(numberOfAlternatingGroups(a2, 5), 3);

    int a3[] = {0, 1, 0};
    CHECK_EQ_INT(numberOfAlternatingGroups(a3, 3), 1);

    puts("3206. Alternating Groups I: OK");
    return 0;
}
