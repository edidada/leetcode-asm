#include <stdio.h>
#include "leetcode.h"
#include "test_util.h"

int main(void) {
    char *t1[][2] = {{"MUC", "LHR"}, {"JFK", "MUC"}, {"SFO", "SJC"}, {"LHR", "SFO"}};
    char **tp1[4] = {t1[0], t1[1], t1[2], t1[3]};
    int c1[4] = {2, 2, 2, 2};
    int n1 = 0;
    char **r1 = findItinerary(tp1, 4, c1, &n1);
    CHECK_EQ_INT(n1, 5);
    const char *e1[5] = {"JFK", "MUC", "LHR", "SFO", "SJC"};
    for (int i = 0; i < 5; i++) CHECK_STR_EQ(r1[i], (char *)e1[i]);

    char *t2[][2] = {{"JFK", "SFO"}, {"JFK", "ATL"}, {"SFO", "ATL"}, {"ATL", "JFK"}, {"ATL", "SFO"}};
    char **tp2[5] = {t2[0], t2[1], t2[2], t2[3], t2[4]};
    int c2[5] = {2, 2, 2, 2, 2};
    int n2 = 0;
    char **r2 = findItinerary(tp2, 5, c2, &n2);
    CHECK_EQ_INT(n2, 6);
    const char *e2[6] = {"JFK", "ATL", "JFK", "SFO", "ATL", "SFO"};
    for (int i = 0; i < 6; i++) CHECK_STR_EQ(r2[i], (char *)e2[i]);

    char *t3[][2] = {{"JFK", "KUL"}, {"JFK", "NRT"}, {"NRT", "JFK"}};
    char **tp3[3] = {t3[0], t3[1], t3[2]};
    int c3[3] = {2, 2, 2};
    int n3 = 0;
    char **r3 = findItinerary(tp3, 3, c3, &n3);
    CHECK_EQ_INT(n3, 4);
    const char *e3[4] = {"JFK", "NRT", "JFK", "KUL"};
    for (int i = 0; i < 4; i++) CHECK_STR_EQ(r3[i], (char *)e3[i]);
    puts("332. Reconstruct Itinerary: OK");
    return 0;
}