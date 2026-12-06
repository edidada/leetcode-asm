#include <stdbool.h>
#include <stdint.h>

#include "test_util.h"

int countPairsMeals(int *deliciousness, int deliciousnessSize);

int main(void)
{
    int a1[] = {1, 3, 5, 7, 9};
    CHECK_EQ_INT(countPairsMeals(a1, 5), 4);

    int a2[] = {1, 1, 1, 3, 3, 3, 7};
    CHECK_EQ_INT(countPairsMeals(a2, 7), 15);

    int a3[] = {1, 1};
    CHECK_EQ_INT(countPairsMeals(a3, 2), 1);

    int a4[] = {4};
    CHECK_EQ_INT(countPairsMeals(a4, 1), 0);

    int a5[] = {1048576, 1048576};
    CHECK_EQ_INT(countPairsMeals(a5, 2), 1);

    puts("1711. Count Good Meals: OK");
    return 0;
}
