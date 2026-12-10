#include "test_util.h"

typedef struct TimeMap TimeMap;
TimeMap *timeMapCreate(void);
void timeMapSet(TimeMap *obj, char *key, char *value, int timestamp);
char *timeMapGet(TimeMap *obj, char *key, int timestamp);
void timeMapFree(TimeMap *obj);

int main(void)
{
    TimeMap *o = timeMapCreate();
    timeMapSet(o, "foo", "bar", 1);
    CHECK_STR_EQ(timeMapGet(o, "foo", 1), "bar");
    CHECK_STR_EQ(timeMapGet(o, "foo", 3), "bar");
    timeMapSet(o, "foo", "bar2", 4);
    CHECK_STR_EQ(timeMapGet(o, "foo", 4), "bar2");
    CHECK_STR_EQ(timeMapGet(o, "foo", 5), "bar2");
    CHECK_STR_EQ(timeMapGet(o, "nope", 5), "");
    timeMapSet(o, "t", "v1", 10);
    timeMapSet(o, "t", "v2", 20);
    timeMapSet(o, "t", "v3", 30);
    CHECK_STR_EQ(timeMapGet(o, "t", 15), "v1");
    CHECK_STR_EQ(timeMapGet(o, "t", 25), "v2");
    CHECK_STR_EQ(timeMapGet(o, "t", 100), "v3");
    CHECK_STR_EQ(timeMapGet(o, "t", 9), "");
    timeMapFree(o);
    puts("981. Time Based Key-Value Store: OK");
    return 0;
}