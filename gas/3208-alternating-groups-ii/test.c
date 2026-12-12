#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int numberOfAlternatingGroups(int *colors, int colorsSize, int k);

int main(void)
{
    int a1[] = {0, 1, 0, 1, 0};
    int a2[] = {0, 0, 1, 0};
    int a3[] = {1, 1, 1};
    int a4[] = {0, 1};

    CHECK_EQ_INT(numberOfAlternatingGroups(a1, 5, 3), 3);
    CHECK_EQ_INT(numberOfAlternatingGroups(a1, 5, 4), 2);
    CHECK_EQ_INT(numberOfAlternatingGroups(a1, 5, 1), 5);
    CHECK_EQ_INT(numberOfAlternatingGroups(a2, 4, 2), 2);
    CHECK_EQ_INT(numberOfAlternatingGroups(a3, 3, 2), 0);
    CHECK_EQ_INT(numberOfAlternatingGroups(a4, 2, 2), 2);

    puts("3208. Alternating Groups II: OK");
    return 0;
}
