# 2078. Two Furthest Houses With Different Colors（GAS 版）

[LeetCode](https://leetcode.com/problems/two-furthest-houses-with-different-colors/)

## 思路

最远距离一定涉及端点，分别以最后一个和第一个房子的颜色为基准向中间扫描。

## GAS 要点

- 两趟扫描取最大距离；颜色相同就跳过。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)
