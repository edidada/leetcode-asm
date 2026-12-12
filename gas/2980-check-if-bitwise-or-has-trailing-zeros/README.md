# 2980. Check if Bitwise OR Has Trailing Zeros（GAS 版）

[LeetCode](https://leetcode.com/problems/check-if-bitwise-or-has-trailing-zeros/)

## 思路

按位或的最低位是 1 当且仅当参与的数里有奇数。所以要留下末尾的 0，参与的数必须全是偶数；又要求至少选两个，因此只要数组里偶数不少于 2 个就成立。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)

> LeetCode does not accept assembly submissions; verified by the C test driver locally and in CI.
