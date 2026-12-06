#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

bool canReach(char *s, int minJump, int maxJump);

int main(void)
{
    CHECK(canReach("011010", 2, 3));
    CHECK(!canReach("011011", 2, 3));
    CHECK(canReach("0000", 2, 3));
    CHECK(canReach("00", 1, 1));
    CHECK(!canReach("01", 1, 1));
    CHECK(canReach("0", 1, 1));

    puts("1871. Jump Game VII: OK");
    return 0;
}
