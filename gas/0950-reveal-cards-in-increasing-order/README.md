# 950. Reveal Cards In Increasing Order（GAS 版）

[LeetCode](https://leetcode.com/problems/reveal-cards-in-increasing-order/)

## 思路

把牌升序排序，同时维护一个下标队列：按升序依次把牌放到队首下标，再把下一个下标挪到队尾，得到的下标序列即为答案。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n²)（含排序）
- 空间：O(n)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
