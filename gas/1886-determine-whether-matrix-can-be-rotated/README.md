# 1886. Determine Whether Matrix Can Be Rotated（GAS 版）

[LeetCode](https://leetcode.com/problems/determine-whether-matrix-can-be-rotated/)

## 思路

依次检查旋转 0、90、180、270 度后是否等于 target，四种旋转的坐标映射各不相同。

## GAS 要点

- 旋转检查封装成子例程，用旋转次数选择映射分支；n 取列宽数组首项。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n^2)
- 空间：O(1)
