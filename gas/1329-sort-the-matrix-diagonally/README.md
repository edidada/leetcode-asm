# 1329. Sort the Matrix Diagonally（GAS 版）

[LeetCode](https://leetcode.com/problems/sort-the-matrix-diagonally/)

## 思路

同一对角线上的元素满足 `行号 - 列号` 相同。把所有从「首行」或「首列」出发的对角线各扫一遍：把元素取到缓冲区，插入排序后再按原位置写回。

对角线总数为 `rows + cols - 1`，每个元素只被处理一次。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(mn * min(m,n)) 最坏（插入排序）
- 空间：O(mn)
## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
