#include "test_util.h"

int numberOfStableArrays(int zero, int one, int limit);

int main(void)
{
    CHECK_EQ_INT(numberOfStableArrays(1, 1, 2), 2);
    CHECK_EQ_INT(numberOfStableArrays(1, 2, 1), 1);
    CHECK_EQ_INT(numberOfStableArrays(3, 3, 2), 14);
    CHECK_EQ_INT(numberOfStableArrays(2, 2, 1), 2);
    CHECK_EQ_INT(numberOfStableArrays(1, 1, 1), 2);
    CHECK_EQ_INT(numberOfStableArrays(1, 1, 200), 2);

    puts("3129. Find All Possible Stable Binary Arrays I: OK");
    return 0;
}
