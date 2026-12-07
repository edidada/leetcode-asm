#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

bool sumOfNumberAndReverse(int num);

int main(void)
{
    CHECK(sumOfNumberAndReverse(443));
    CHECK(!sumOfNumberAndReverse(63));
    CHECK(sumOfNumberAndReverse(181));
    CHECK(sumOfNumberAndReverse(0));
    CHECK(!sumOfNumberAndReverse(1));
    CHECK(sumOfNumberAndReverse(2));

    puts("2443. Sum of Number and Its Reverse: OK");
    return 0;
}
