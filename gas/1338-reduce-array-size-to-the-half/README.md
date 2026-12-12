# 1338. Reduce Array Size to The Half（GAS 版）

[LeetCode](https://leetcode.com/problems/reduce-array-size-to-the-half/)

## 思路

计数得到每个值的出现频次，把所有频次降序排序，从大到小累加，达到 n/2 即停止，累加使用的频次数就是最少集合大小。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(V + F log F)
- 空间：O(V)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
