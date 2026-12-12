#include "test_util.h"

char **watchedVideosByFriends(char ***watchedVideos, int n, int *watchedVideosColSize,
                               int **friends, int friendsSize, int *friendsColSize,
                               int id, int level, int *returnSize);

int main(void)
{
    char v1a[] = "A", v1b[] = "B", v1c[] = "C", v1d[] = "D";
    char *w0[2] = {v1a, v1b};
    char *w1[1] = {v1c};
    char *w2[2] = {v1b, v1c};
    char *w3[1] = {v1d};
    char **vids[4] = {w0, w1, w2, w3};
    int vcs[4] = {2, 1, 2, 1};
    int f0[2] = {1, 2};
    int f1[2] = {0, 3};
    int f2[2] = {0, 3};
    int f3[2] = {1, 2};
    int *fr[4] = {f0, f1, f2, f3};
    int fcs[4] = {2, 2, 2, 2};

    int n1 = 0;
    char **r1 = watchedVideosByFriends(vids, 4, vcs, fr, 4, fcs, 0, 1, &n1);
    CHECK_EQ_INT(n1, 2);
    CHECK_STR_EQ(r1[0], "B");
    CHECK_STR_EQ(r1[1], "C");

    int n2 = 0;
    char **r2 = watchedVideosByFriends(vids, 4, vcs, fr, 4, fcs, 0, 2, &n2);
    CHECK_EQ_INT(n2, 1);
    CHECK_STR_EQ(r2[0], "D");

    int n3 = 0;
    char **r3 = watchedVideosByFriends(vids, 4, vcs, fr, 4, fcs, 0, 0, &n3);
    CHECK_EQ_INT(n3, 2);
    CHECK_STR_EQ(r3[0], "A");
    CHECK_STR_EQ(r3[1], "B");
    puts("1311. Get Watched Videos by Your Friends: OK");
    return 0;
}