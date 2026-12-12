# 3128. Right Triangles（GAS 版）

[LeetCode](https://leetcode.com/problems/right-triangles/)

## 思路

直角顶点必须在某个 1 上，另外两个 1 分别与该点同行、同列。
因此先统计每行和每列的 1 的个数，再枚举每个 1 作为直角顶点，
它对答案的贡献是 `(行内 1 数 - 1) * (列内 1 数 - 1)`。

## GAS 要点

- 辅助数据放在 .bss 静态缓冲里，避免大数组占栈。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(mn)
- 空间：O(m + n)

