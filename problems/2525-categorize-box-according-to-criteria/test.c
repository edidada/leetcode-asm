#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

char *categorizeBox(int length, int width, int height, int mass);

int main(void)
{
    CHECK_STR_EQ(categorizeBox(1000, 35, 700, 300), "Heavy");
    CHECK_STR_EQ(categorizeBox(200, 50, 800, 50), "Neither");
    CHECK_STR_EQ(categorizeBox(10000, 1, 1, 1), "Bulky");
    CHECK_STR_EQ(categorizeBox(1, 1, 1000000000, 1), "Bulky");
    CHECK_STR_EQ(categorizeBox(1000, 1000, 1000, 100), "Both");
    CHECK_STR_EQ(categorizeBox(9, 9, 9, 99), "Neither");
    CHECK_STR_EQ(categorizeBox(1, 1, 1, 100), "Heavy");
    CHECK_STR_EQ(categorizeBox(9999, 9999, 9999, 99), "Bulky");

    puts("2525. Categorize Box According to Criteria: OK");
    return 0;
}
