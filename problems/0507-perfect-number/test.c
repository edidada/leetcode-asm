#include <stdbool.h>
#include "test_util.h"

bool checkPerfectNumber(int num);

int main(void)
{
    CHECK(checkPerfectNumber(28) == true);
    CHECK(checkPerfectNumber(6) == true);
    CHECK(checkPerfectNumber(496) == true);
    CHECK(checkPerfectNumber(8128) == true);
    CHECK(checkPerfectNumber(2) == false);
    CHECK(checkPerfectNumber(1) == false);
    CHECK(checkPerfectNumber(27) == false);

    puts("507. Perfect Number: OK");
    return 0;
}