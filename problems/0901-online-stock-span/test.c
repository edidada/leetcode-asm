#include <stdio.h>
#include "leetcode.h"
#include "test_util.h"

int main(void)
{
    StockSpanner *s = stockSpannerCreate();
    int p[] = {100, 80, 60, 70, 60, 75, 85};
    int e[] = {1, 1, 1, 2, 1, 4, 6};
    for (int i = 0; i < 7; i++)
        CHECK_EQ_INT(stockSpannerNext(s, p[i]), e[i]);

    /* 严格递增：跨度为 1..5 */
    StockSpanner *s1 = stockSpannerCreate();
    for (int i = 1; i <= 5; i++)
        CHECK_EQ_INT(stockSpannerNext(s1, i), i);

    /* 严格递减：跨度恒为 1，再来更小的整体合并为 6 */
    StockSpanner *s2 = stockSpannerCreate();
    for (int i = 0; i < 5; i++)
        CHECK_EQ_INT(stockSpannerNext(s2, 100 - i), 1);
    CHECK_EQ_INT(stockSpannerNext(s2, 100), 6);

    /* 相等价格也算入跨度 */
    StockSpanner *s3 = stockSpannerCreate();
    CHECK_EQ_INT(stockSpannerNext(s3, 10), 1);
    CHECK_EQ_INT(stockSpannerNext(s3, 10), 2);
    CHECK_EQ_INT(stockSpannerNext(s3, 10), 3);

    puts("901. Online Stock Span: OK");
    return 0;
}