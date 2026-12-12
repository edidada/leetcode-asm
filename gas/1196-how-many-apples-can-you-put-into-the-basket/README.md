# 1196. How Many Apples Can You Put into the Basket（GAS 版）

[LeetCode](https://leetcode.com/problems/how-many-apples-can-you-put-into-the-basket/)

## 思路

升序排序后按重量从小到大累加，超过 5000 克即停止，能装的个数就是答案。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n^2)
- 空间：O(1)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
