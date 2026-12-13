#include <stdbool.h>
#include "test_util.h"

bool validUtf8(int *data, int dataSize);

int main(void)
{
    {
        int d[] = {197, 130, 1};
        CHECK(validUtf8(d, 3));
    }
    {
        int d[] = {235, 140, 4};
        CHECK(!validUtf8(d, 3));
    }
    {
        int d[] = {10};
        CHECK(validUtf8(d, 1));
    }
    {
        int d[] = {240, 162, 138, 147, 145};
        CHECK(validUtf8(d, 5));
    }
    {
        int d[] = {145};
        CHECK(!validUtf8(d, 1));
    }

    puts("393. UTF-8 Validation: OK");
    return 0;
}