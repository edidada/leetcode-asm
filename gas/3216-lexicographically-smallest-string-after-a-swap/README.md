# 3216. Lexicographically Smallest String After a Swap（GAS 版）

[LeetCode](https://leetcode.com/problems/lexicographically-smallest-string-after-a-swap/)

## 思路

要让字典序最小，应尽量让更靠前的位置变小。从左到右找到第一个 `s[i] > s[i+1]` 且两个字符奇偶性相同的位置，交换后返回即可；找不到则不交换。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)

