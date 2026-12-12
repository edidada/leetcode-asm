# 3819. Rotate Non Negative Elements（GAS 版）

[LeetCode](https://leetcode.com/problems/rotate-non-negative-elements/)

## 思路

按原顺序收集非负元素，`k % m` 左旋后按「非负位置出现顺序」逐个填回，负数位置不动；结果复制到静态数组返回。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(n)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
