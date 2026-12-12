# 2217. Find Palindrome With Fixed Length（GAS 版）

[LeetCode](https://leetcode.com/problems/find-palindrome-with-fixed-length/)

## 思路

长度为 `L` 的回文完全由前 `h = ⌈L/2⌉` 位决定：前半段按升序递增，每个前半段对应一个回文。

第 `k` 个回文的前半段是 `10^(h-1) + k - 1`，把它按位拆出来后镜像拼回（`L` 为奇数时去掉中间重复位）。可用回文总数为 `9·10^(h-1)`，`k` 超过则返回 `-1`。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(m·L)
- 空间：O(m)

> LeetCode does not accept assembly submissions; verified by the C test driver locally and in CI.
