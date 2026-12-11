# 2652. Sum Multiples（GAS 版）

[LeetCode](https://leetcode.com/problems/sum-multiples/)

## 思路

从 1 遍历到 n，依次判断每个数能否被 3、5、7 整除，任意一个成立就加入总和。只要整除即可，无需去重，因为每个数只累加一次。

## GAS 要点

- 32 位除法用 divl，每次除法前把 edx 清零。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)

