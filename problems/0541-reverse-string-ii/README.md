# 541. Reverse String II

- 语言：NASM / GAS（AT&T），System V AMD64 ABI
- 思路：以 `2k` 为步长扫描，每段把前 `k` 个字符原地首尾交换（段尾不足 `k` 时以串尾为界）。
- 复杂度：时间 O(n)，空间 O(1)（原地）。

## 测试

- "abcdefg"/2 → "bacdfeg"；"abcd"/2 → "bacd"；"abc"/5 → "cba"；"a"/1 → "a"。