#include <stdio.h>
#include "leetcode.h"
#include "test_util.h"

int main(void) {
    int price1[] = {2, 5};
    int s1a[] = {3, 0, 5};
    int s1b[] = {1, 2, 10};
    int *sp1[] = {s1a, s1b};
    int cs1[] = {3, 3};
    int nd1[] = {3, 2};
    CHECK_EQ_INT(shoppingOffers(price1, 2, sp1, 2, cs1, nd1, 2), 14);

    int price2[] = {2, 3, 4};
    int s2a[] = {1, 1, 0, 4};
    int s2b[] = {2, 2, 1, 9};
    int *sp2[] = {s2a, s2b};
    int cs2[] = {4, 4};
    int nd2[] = {1, 2, 1};
    CHECK_EQ_INT(shoppingOffers(price2, 3, sp2, 2, cs2, nd2, 3), 11);

    int price3[] = {2, 2};
    int s3a[] = {1, 1, 3};
    int *sp3[] = {s3a};
    int cs3[] = {3};
    int nd3[] = {2, 2};
    CHECK_EQ_INT(shoppingOffers(price3, 2, sp3, 1, cs3, nd3, 2), 6);

    int price4[] = {9};
    int s4a[] = {1, 1};
    int *sp4[] = {s4a};
    int cs4[] = {2};
    int nd4[] = {0};
    CHECK_EQ_INT(shoppingOffers(price4, 1, sp4, 1, cs4, nd4, 1), 0);

    int price5[] = {1, 1, 1};
    int s5a[] = {1, 1, 1, 2};
    int *sp5[] = {s5a};
    int cs5[] = {4};
    int nd5[] = {3, 3, 3};
    CHECK_EQ_INT(shoppingOffers(price5, 3, sp5, 1, cs5, nd5, 3), 6);
    puts("638. Shopping Offers: OK");
    return 0;
}