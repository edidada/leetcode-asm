#include <stdbool.h>
#include "test_util.h"

int countMatches(char ***items, int itemsSize, int *itemsColSize, char *ruleKey, char *ruleValue);

int main(void)
{
    char *i0[] = {"phone", "blue", "pixel"};
    char *i1[] = {"computer", "silver", "lenovo"};
    char *i2[] = {"phone", "gold", "iphone"};
    char **a[] = {i0, i1, i2};
    int ca[3] = {3, 3, 3};
    CHECK_EQ_INT(countMatches(a, 3, ca, "color", "silver"), 1);
    CHECK_EQ_INT(countMatches(a, 3, ca, "type", "phone"), 2);
    CHECK_EQ_INT(countMatches(a, 3, ca, "name", "pixel"), 1);

    puts("1773. Count Items Matching a Rule: OK");
    return 0;
}