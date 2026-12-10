#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int maxLength(int *ribbons, int ribbonsSize, int k);

int main(void)
{
    int a1[] = {9, 7, 5};
    CHECK_EQ_INT(maxLength(a1, 3, 3), 5);

    int a2[] = {7, 5, 5};
    CHECK_EQ_INT(maxLength(a2, 3, 4), 3);

    int a3[] = {4, 4};
    CHECK_EQ_INT(maxLength(a3, 2, 2), 4);

    int a4[] = {1};
    CHECK_EQ_INT(maxLength(a4, 1, 1), 1);

    int a5[] = {1};
    CHECK_EQ_INT(maxLength(a5, 1, 2), 0);

    int a6[] = {5, 7};
    CHECK_EQ_INT(maxLength(a6, 2, 2), 5);

    puts("1891. Cutting Ribbons: OK");
    return 0;
}
