#include <stdbool.h>
#include "test_util.h"

bool predictTheWinner(int *nums, int numsSize);

int main(void)
{
    {
        int a[] = {1, 5, 2};
        CHECK(predictTheWinner(a, 3) == false);
    }
    {
        int a[] = {1, 5, 233, 7};
        CHECK(predictTheWinner(a, 4) == true);
    }
    {
        int a[] = {1};
        CHECK(predictTheWinner(a, 1) == true);
    }
    {
        int a[] = {1, 1};
        CHECK(predictTheWinner(a, 2) == true);
    }

    puts("486. Predict the Winner: OK");
    return 0;
}