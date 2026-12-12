# 2156. Find Substring With Given Hash Value（GAS 版）

[LeetCode](https://leetcode.com/problems/find-substring-with-given-hash-value/)

## 思路

题面哈希把最低位权给子串首字符，因此从尾部往前滚最自然：

`H(i-1) = val(i-1) + power·H(i) − power^k·val(i+k-1) (mod m)`

先算出最后一个长度为 `k` 的子串哈希，再一路左移，记录哈希等于目标值的最小起点，最后拷出该子串。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)

> LeetCode does not accept assembly submissions; verified by the C test driver locally and in CI.
