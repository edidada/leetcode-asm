#include <stdbool.h>
#include "test_util.h"

bool isHappy(int n);

int main(void)
{
    CHECK(isHappy(19));
    CHECK(!isHappy(2));
    CHECK(isHappy(1));
    CHECK(isHappy(7));
    CHECK(!isHappy(116));
    CHECK(isHappy(1000));

    puts("202. Happy Number: OK");
    return 0;
}
