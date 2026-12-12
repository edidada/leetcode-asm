# 3355. Zero Array Transformation I（GAS 版）

[LeetCode](https://leetcode.com/problems/zero-array-transformation-i/)

## 思路

查询 `[l, r]` 允许把区间内任意下标减 1，所以一个下标最终能减去的次数等于覆盖它的查询个数。只要每个下标的覆盖次数都不小于 `nums[i]`，就一定能归零。

用差分数组统计覆盖次数，再做一遍前缀和与 `nums` 比较即可。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n + m)
- 空间：O(n)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
