#include <stddef.h>
#include "test_util.h"

int *numOfBurgers(int tomatoSlices, int cheeseSlices, int *returnSize);

int main(void)
{
    int n = 0;
    int *r = numOfBurgers(16, 7, &n);
    CHECK_EQ_INT(n, 2);
    CHECK_EQ_INT(r[0], 1);
    CHECK_EQ_INT(r[1], 6);

    int n2 = 0;
    int *r2 = numOfBurgers(17, 4, &n2);
    CHECK_EQ_INT(n2, 0);
    CHECK(r2 == NULL);

    int n3 = 0;
    int *r3 = numOfBurgers(4, 17, &n3);
    CHECK_EQ_INT(n3, 0);

    int n4 = 0;
    int *r4 = numOfBurgers(0, 0, &n4);
    CHECK_EQ_INT(n4, 2);
    CHECK_EQ_INT(r4[0], 0);
    CHECK_EQ_INT(r4[1], 0);
    puts("1276. Number of Burgers with No Waste of Ingredients: OK");
    return 0;
}