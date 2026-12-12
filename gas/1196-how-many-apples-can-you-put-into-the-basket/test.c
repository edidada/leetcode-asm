#include <stdbool.h>
#include "test_util.h"

int maxNumberOfApples(int *arr, int arrSize);

int main(void)
{
    int a[] = {900, 400, 800, 600, 120, 500, 200};
    CHECK_EQ_INT(maxNumberOfApples(a, 7), 7);
    int b[] = {10000, 5000, 6000};
    CHECK_EQ_INT(maxNumberOfApples(b, 3), 1);
    int c[] = {1000, 1000, 1000, 1000, 1000, 1000};
    CHECK_EQ_INT(maxNumberOfApples(c, 6), 5);

    puts("1196. How Many Apples Can You Put into the Basket: OK");
    return 0;
}