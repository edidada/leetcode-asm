#include <stdbool.h>
#include "test_util.h"

bool *prefixesDivBy5(int *nums, int numsSize, int *returnSize);

int main(void)
{
    int a1[] = {0, 1, 1};
    int size = 0;
    bool e1[] = {true, false, false};
    bool *r = prefixesDivBy5(a1, 3, &size);
    CHECK_EQ_INT(size, 3);
    for (int i = 0; i < 3; ++i)
        CHECK(r[i] == e1[i]);

    int a2[] = {1, 1, 1};
    bool e2[] = {false, false, false};
    r = prefixesDivBy5(a2, 3, &size);
    for (int i = 0; i < 3; ++i)
        CHECK(r[i] == e2[i]);

    int a3[] = {0, 1, 1, 1, 1, 1};
    bool e3[] = {true, false, false, false, true, false};
    r = prefixesDivBy5(a3, 6, &size);
    for (int i = 0; i < 6; ++i)
        CHECK(r[i] == e3[i]);

    int a4[] = {1, 0, 1};
    bool e4[] = {false, false, true};
    r = prefixesDivBy5(a4, 3, &size);
    for (int i = 0; i < 3; ++i)
        CHECK(r[i] == e4[i]);

    puts("1018. Binary Prefix Divisible By 5: OK");
    return 0;
}
