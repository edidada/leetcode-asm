#include "test_util.h"

int eatenApples(int *apples, int *days, int n);

int main(void)
{
    int a1[] = {1, 2, 3, 5, 2}, d1[] = {3, 2, 1, 4, 2};
    CHECK_EQ_INT(eatenApples(a1, d1, 5), 7);
    int a2[] = {3, 0, 0, 0, 0, 2}, d2[] = {3, 0, 0, 0, 0, 2};
    CHECK_EQ_INT(eatenApples(a2, d2, 6), 5);
    puts("1705. Maximum Number of Eaten Apples: OK");
    return 0;
}
