# 1773. Count Items Matching a Rule（GAS 版）

[LeetCode](https://leetcode.com/problems/count-items-matching-a-rule/)

## 思路

把 `ruleKey` 映射到 0/1/2 三列，然后逐条比较该列字符串与 `ruleValue`。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n * L)
- 空间：O(1)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
