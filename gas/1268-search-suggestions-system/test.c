#include "test_util.h"

char ***suggestedProducts(char **products, int productsSize, char *searchWord,
                          int *returnSize, int ***returnColumnSizes);

static int row_has(char **row, int n, const char *s)
{
    for (int i = 0; i < n; i++)
        if (strcmp(row[i], s) == 0)
            return 1;
    return 0;
}

int main(void)
{
    char *p1[] = {"mobile", "mouse", "moneypot", "monitor", "mousepad"};
    int n1 = 0;
    int *rcs1 = NULL;
    char ***r1 = suggestedProducts(p1, 5, "mouse", &n1, (int ***)&rcs1);
    CHECK_EQ_INT(n1, 5);
    CHECK_EQ_INT(rcs1[0], 3);
    CHECK_EQ_INT(rcs1[2], 2);
    CHECK_EQ_INT(rcs1[4], 2);
    CHECK_EQ_INT(row_has(r1[1], rcs1[1], "mobile"), 1);
    CHECK_EQ_INT(row_has(r1[1], rcs1[1], "moneypot"), 1);
    CHECK_EQ_INT(row_has(r1[1], rcs1[1], "monitor"), 1);
    CHECK_EQ_INT(row_has(r1[2], rcs1[2], "mouse"), 1);
    CHECK_EQ_INT(row_has(r1[2], rcs1[2], "mousepad"), 1);

    char *p2[] = {"havana"};
    int n2 = 0;
    int *rcs2 = NULL;
    char ***r2 = suggestedProducts(p2, 1, "havana", &n2, (int ***)&rcs2);
    CHECK_EQ_INT(n2, 6);
    CHECK_EQ_INT(rcs2[0], 1);
    CHECK_STR_EQ(r2[0][0], "havana");
    CHECK_EQ_INT(rcs2[5], 1);

    char *p3[] = {"bags", "baggage", "banner", "box", "cloths"};
    int n3 = 0;
    int *rcs3 = NULL;
    char ***r3 = suggestedProducts(p3, 5, "bags", &n3, (int ***)&rcs3);
    CHECK_EQ_INT(n3, 4);
    CHECK_EQ_INT(row_has(r3[0], rcs3[0], "baggage"), 1);
    CHECK_EQ_INT(row_has(r3[1], rcs3[1], "baggage"), 1);
    CHECK_EQ_INT(row_has(r3[1], rcs3[1], "bags"), 1);
    CHECK_EQ_INT(row_has(r3[2], rcs3[2], "baggage"), 1);
    CHECK_EQ_INT(row_has(r3[2], rcs3[2], "bags"), 1);
    CHECK_EQ_INT(rcs3[3], 1);
    puts("1268. Search Suggestions System: OK");
    return 0;
}