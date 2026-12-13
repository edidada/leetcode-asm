#include "leetcode.h"
#include "test_util.h"

int numMusicPlaylists(int n, int goal, int k);

int main(void)
{
    CHECK_EQ_INT(numMusicPlaylists(3, 3, 1), 6);
    CHECK_EQ_INT(numMusicPlaylists(2, 3, 0), 6);
    CHECK_EQ_INT(numMusicPlaylists(2, 3, 1), 2);
    CHECK_EQ_INT(numMusicPlaylists(1, 1, 0), 1);
    puts("920. Number of Music Playlists: OK");
    return 0;
}