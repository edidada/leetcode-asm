# 1249. Minimum Remove to Make Valid Parentheses（GAS 版）

[LeetCode](https://leetcode.com/problems/minimum-remove-to-make-valid-parentheses/)

## 思路

两遍扫描 + 一个删除标记数组：

1. 左到右扫：遇到 `'('` 压栈（存下标）；遇到 `')'` 时如果栈空，说明这个右括号没有配对，标记删除，否则弹栈。
2. 扫完后栈里剩下的 `'('` 都没有配对，逐个标记删除。
3. 把未标记的字符按原顺序压实回原缓冲区并补 `'\0'`。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(n)
## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
