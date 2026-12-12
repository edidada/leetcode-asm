# 946. Validate Stack Sequences（GAS 版）

[LeetCode](https://leetcode.com/problems/validate-stack-sequences/)

## 思路

用一个静态栈模拟入栈/出栈：按 `pushed` 顺序压栈，随后当栈顶等于 `popped[j]` 时连续弹出并推进 j；最后 j 走完 popped 即合法。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(n)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
