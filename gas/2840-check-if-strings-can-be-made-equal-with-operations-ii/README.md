# 2840. Check if Strings Can be Made Equal With Operations II（GAS 版）

[LeetCode](https://leetcode.com/problems/check-if-strings-can-be-made-equal-with-operations-ii/)

## 思路

允许的操作只会在同奇偶性的下标之间交换字符，因此奇数位与偶数位的字符集合分别守恒。

分别统计两串「偶数位字符」和「奇数位字符」的出现次数，完全一致即可以变成相同。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)

> LeetCode does not accept assembly submissions; verified by the C test driver locally and in CI.
