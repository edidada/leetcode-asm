# 3675. Minimum Operations to Transform String（GAS 版）

[LeetCode](https://leetcode.com/problems/minimum-operations-to-transform-string/)

## 思路

一次操作会把「某个字符的全部出现」推进一格，因此不同字符的推进可以合并进行：先推进需要步数多的字符，路过的字母会被顺带推走，不会增加总代价。

所以答案就是所有出现过的字符里，最少需要推进到 `a` 的步数的最大值：

```
need(c) = (26 - (c - 'a')) % 26
```

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
