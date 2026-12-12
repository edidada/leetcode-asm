# 3477. Fruits Into Baskets II（GAS 版）

[LeetCode](https://leetcode.com/problems/fruits-into-baskets-ii/)

## 思路

按顺序处理每个水果，在篮子中寻找第一个容量足够且尚未使用的篮子；找到就占用，找不到则计入无法放置的数量。用静态数组标记篮子是否已使用。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(fruitsSize × basketsSize)
- 空间：O(basketsSize)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
