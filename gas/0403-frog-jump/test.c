#include <stdbool.h>
#include "test_util.h"

bool canCross(int *stones, int stonesSize);

int main(void)
{
    {
        int s[] = {0, 1, 3, 5, 6, 8, 12, 17};
        CHECK(canCross(s, 8));
    }
    {
        int s[] = {0, 1, 2, 3, 4, 8, 9, 11};
        CHECK(!canCross(s, 8));
    }
    {
        int s[] = {0, 2};
        CHECK(!canCross(s, 2));
    }
    {
        int s[] = {0};
        CHECK(canCross(s, 1));
    }

    puts("403. Frog Jump: OK");
    return 0;
}