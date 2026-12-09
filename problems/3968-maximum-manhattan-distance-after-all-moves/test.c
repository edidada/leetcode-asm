#include <stdbool.h>
#include "test_util.h"

int maxDistance(char *moves);

int main(void)
{
    CHECK_EQ_INT(maxDistance("L_D_"), 4);
    CHECK_EQ_INT(maxDistance("U_R"), 3);
    CHECK_EQ_INT(maxDistance("____"), 4);
    CHECK_EQ_INT(maxDistance("UD"), 0);
    CHECK_EQ_INT(maxDistance("UUU"), 3);

    puts("3968. Maximum Manhattan Distance After All Moves: OK");
    return 0;
}