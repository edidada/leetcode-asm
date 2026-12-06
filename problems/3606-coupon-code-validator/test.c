#include "test_util.h"

char **validateCoupons(char **code, char **line, unsigned char *active, int n, int *returnSize);

int main(void)
{
    static char *c1[] = {(char *)"SAVE20", (char *)"", (char *)"PHARMA5", (char *)"SAVE@20"};
    static char *l1[] = {(char *)"restaurant", (char *)"grocery", (char *)"pharmacy", (char *)"restaurant"};
    static unsigned char a1[] = {1, 1, 1, 1};

    static char *c2[] = {(char *)"GROCERY15", (char *)"ELECTRONICS_50", (char *)"DISCOUNT10"};
    static char *l2[] = {(char *)"grocery", (char *)"electronics", (char *)"invalid"};
    static unsigned char a2[] = {0, 1, 1};

    int rs = 0;
    char **r;

    r = validateCoupons(c1, l1, a1, 4, &rs);
    CHECK_EQ_INT(rs, 2);
    CHECK_STR_EQ(r[0], "PHARMA5");
    CHECK_STR_EQ(r[1], "SAVE20");

    r = validateCoupons(c2, l2, a2, 3, &rs);
    CHECK_EQ_INT(rs, 1);
    CHECK_STR_EQ(r[0], "ELECTRONICS_50");

    puts("3606. Coupon Code Validator: OK");
    return 0;
}
