# 3354. Make Array Elements Equal to Zero（GAS 版）

[LeetCode](https://leetcode.com/problems/make-array-elements-equal-to-zero/)

## 思路

对每个 `nums[i] == 0` 的起点，设其左侧元素之和为 `L`、右侧元素之和为 `R`。分析移动过程中来回反弹的规律可知：

- 若 `L == R`，向左或向右都能使整个数组归零，贡献 2 种选择；
- 若 `|L - R| == 1`，恰好有一个方向可行，贡献 1 种选择；
- 否则该起点不产生有效选择。

用前缀和扫描一遍即可。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
