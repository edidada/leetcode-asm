#include <stdbool.h>
#include "test_util.h"

bool pyramidTransition(char *bottom, char **allowed, int allowedSize);

int main(void)
{
    char *a1[3] = {"BCG", "CDE", "GEF"};
    char b1[4] = "BCD";
    CHECK_EQ_INT(pyramidTransition(b1, a1, 3) ? 1 : 0, 1);

    char *a2[3] = {"BCG", "CDE", "GEF"};
    char b2[4] = "AAB";
    CHECK_EQ_INT(pyramidTransition(b2, a2, 3) ? 1 : 0, 0);

    char *a3[2] = {"ACD", "BCE"};
    char b3[3] = "AB";
    CHECK_EQ_INT(pyramidTransition(b3, a3, 2) ? 1 : 0, 0);

    char *a4[2] = {"ABC"};
    char b4[3] = "AB";
    CHECK_EQ_INT(pyramidTransition(b4, a4, 1) ? 1 : 0, 1);

    char *a5[1] = {"AAA"};
    char b5[2] = "A";
    CHECK_EQ_INT(pyramidTransition(b5, a5, 1) ? 1 : 0, 1);

    puts("756. Pyramid Transition Matrix: OK");
    return 0;
}