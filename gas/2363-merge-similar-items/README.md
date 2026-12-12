# 2363. Merge Similar Items（GAS 版）

[LeetCode](https://leetcode.com/problems/merge-similar-items/)

## 思路

值域不超过 1000，用按值索引的累加数组和存在标记，把两个数组的权重相加，再按值升序输出 `[value, weightSum]`。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(V + n)
- 空间：O(V)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
