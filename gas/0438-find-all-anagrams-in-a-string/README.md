# 438. Find All Anagrams in a String

定长滑动窗口 + 26 字母计数。窗口长度固定为 p 的长度，维护 matches = 计数为 0 的字母个数，matches == 26 时窗口即 p 的字母异位词。

- 静态输出缓冲 out438[100005]，结果写入后由 eturnSize 带回长度。
- 手写 strlen 求 plen / slen；plen == 0 或 slen < plen 直接返回空。
- 每个字符进出窗口各调整一次 matches，时间 O(n)，空间 O(1)。