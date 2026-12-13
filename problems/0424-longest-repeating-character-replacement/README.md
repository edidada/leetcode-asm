# 424. Longest Repeating Character Replacement

- 语言：NASM / GAS（AT&T），System V AMD64 ABI
- 思路：滑动窗口，统计窗口内各字母频次与最大频次；当「窗口长度 − 最大频次 > k」时右移左边界。
- 复杂度：时间 O(n)，空间 O(1)（26 个计数）。

## 测试

- `ABAB, k=2` → 4；`AABABBA, k=1` → 4；全同串且 k=0 → 4。