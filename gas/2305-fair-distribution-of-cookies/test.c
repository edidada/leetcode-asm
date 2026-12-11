#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int distributeCookies(int *cookies, int cookiesSize, int k);

int main(void)
{
    int a1[] = {8, 15, 10, 20, 8};
    CHECK_EQ_INT(distributeCookies(a1, 5, 2), 31);

    int a2[] = {6, 1, 3, 2, 2, 4, 1, 2};
    CHECK_EQ_INT(distributeCookies(a2, 8, 3), 7);

    int a3[] = {1, 1, 1, 1};
    CHECK_EQ_INT(distributeCookies(a3, 4, 4), 1);

    int a4[] = {5};
    CHECK_EQ_INT(distributeCookies(a4, 1, 1), 5);

    int a5[] = {10, 20};
    CHECK_EQ_INT(distributeCookies(a5, 2, 2), 20);

    puts("2305. Fair Distribution of Cookies: OK");
    return 0;
}
