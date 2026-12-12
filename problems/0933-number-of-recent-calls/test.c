#include "test_util.h"

typedef struct RecentCounter RecentCounter;
RecentCounter *recentCounterCreate(void);
int recentCounterPing(RecentCounter *obj, int t);
void recentCounterFree(RecentCounter *obj);

int main(void)
{
    RecentCounter *o = recentCounterCreate();
    CHECK_EQ_INT(recentCounterPing(o, 1), 1);
    CHECK_EQ_INT(recentCounterPing(o, 100), 2);
    CHECK_EQ_INT(recentCounterPing(o, 3001), 3);
    CHECK_EQ_INT(recentCounterPing(o, 3002), 3);
    recentCounterFree(o);
    puts("933. Number of Recent Calls: OK");
    return 0;
}