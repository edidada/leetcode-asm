# 3637. Trionic Array I（GAS 版）

[LeetCode](https://leetcode.com/problems/trionic-array-i/)

## 思路

需要存在下标 `0 < p < q < n-1`，使数组分为严格递增、严格递减、严格递增三段。

一次线性扫描即可：

1. 从下标 0 开始尽可能右移 `p`，直到不再严格递增；若 `p == 0`，第一段为空，返回 `false`。
2. 从 `p` 开始尽可能右移 `q`，直到不再严格递减；若 `q == p` 或 `q == n-1`，第二段或第三段为空，返回 `false`。
3. 继续检查剩余部分是否严格递增直到末尾，是则返回 `true`。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
