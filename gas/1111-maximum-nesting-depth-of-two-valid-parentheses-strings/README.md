# 1111. Maximum Nesting Depth of Two Valid Parentheses Strings（GAS 版）

[LeetCode](https://leetcode.com/problems/maximum-nesting-depth-of-two-valid-parentheses-strings/)

## 思路

把括号按「当前深度」分到 A、B 两组，用奇偶来分：

- 遇到 `(`：先按当前深度 `d` 的奇偶决定分组，再 `d++`；
- 遇到 `)`：先 `d--`，再按新的深度奇偶决定分组。

同一组里的深度只会取 0 和 1 两个值交替，因此两组的最大嵌套深度都是 `ceil(原最大深度 / 2)`，满足题目要求的「最大值最小」。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(n)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。