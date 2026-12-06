#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

char *discountPrices(char *sentence, int discount);

int main(void)
{
    char s1[] = "there are $1 $2 and 5$ candies in the shop";
    CHECK_STR_EQ(discountPrices(s1, 50),
                 "there are $0.50 $1.00 and 5$ candies in the shop");

    char s2[] = "1 2 $3 4 $5 $6 7 8$ $9 $10 $";
    CHECK_STR_EQ(discountPrices(s2, 100),
                 "1 2 $0.00 4 $0.00 $0.00 7 8$ $0.00 $0.00 $");

    char s3[] = "$2$3 $10 $100 $1";
    CHECK_STR_EQ(discountPrices(s3, 50), "$2$3 $5.00 $50.00 $0.50");

    char s4[] = "$100";
    CHECK_STR_EQ(discountPrices(s4, 25), "$75.00");

    char s5[] = "$0";
    CHECK_STR_EQ(discountPrices(s5, 50), "$0.00");

    char s6[] = "abc";
    CHECK_STR_EQ(discountPrices(s6, 50), "abc");

    char s7[] = "$12 $7";
    CHECK_STR_EQ(discountPrices(s7, 0), "$12.00 $7.00");

    puts("2288. Apply Discount to Prices: OK");
    return 0;
}
