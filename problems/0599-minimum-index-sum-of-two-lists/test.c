#include "leetcode.h"
#include "test_util.h"

int main(void)
{
    char *a1[] = {"Shogun", "Tapioca Express", "Burger King", "KFC"};
    char *b1[] = {"Piatti", "The Grill at Torrey Pines", "Hungry Hunter Steakhouse", "Shogun"};
    int rs = 0;
    int *r = findRestaurant(a1, 4, b1, 4, &rs);
    int e1[] = {0};
    CHECK_EQ_INT(rs, 1);
    CHECK_INT_ARRAY(r, e1, 1);

    char *b2[] = {"KFC", "Shogun", "Burger King"};
    r = findRestaurant(a1, 4, b2, 3, &rs);
    int e2[] = {3};
    CHECK_EQ_INT(rs, 1);
    CHECK_INT_ARRAY(r, e2, 1);

    char *a3[] = {"Shogun", "KFC"};
    char *b3[] = {"KFC", "Shogun"};
    r = findRestaurant(a3, 2, b3, 2, &rs);
    int e3[] = {0, 1};
    CHECK_EQ_INT(rs, 2);
    CHECK_INT_ARRAY(r, e3, 2);

    char *a4[] = {"a", "b", "c"};
    char *b4[] = {"d", "e"};
    r = findRestaurant(a4, 3, b4, 2, &rs);
    CHECK_EQ_INT(rs, 0);

    puts("599. Minimum Index Sum of Two Lists: OK");
    return 0;
}
