#include <stdbool.h>
#include <stdint.h>

#include "test_util.h"

bool isBalanced(char *num);

int main(void)
{
    CHECK(isBalanced("24123"));
    CHECK(!isBalanced("1234"));
    CHECK(isBalanced("0"));
    CHECK(isBalanced("11"));
    CHECK(!isBalanced("10"));

    puts("3340. Check Balanced String: OK");
    return 0;
}
