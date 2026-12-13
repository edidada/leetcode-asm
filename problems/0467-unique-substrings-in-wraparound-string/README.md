# 467. Unique Substrings in Wraparound String

- 语言：NASM / GAS（AT&T），System V AMD64 ABI
- 思路：环绕串中「以某字母结尾」的不同子串个数等于该字母结尾的最长连续段长度，所以边扫边维护当前连续长度，按字母取最大值后求和。
- 复杂度：时间 O(n)，空间 O(1)（26 个计数）。

## 测试

- `a` → 1；`cac` → 2；`zab` → 6；整字母表 → 26。