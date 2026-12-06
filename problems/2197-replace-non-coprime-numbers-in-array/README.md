# 2197. Replace Non-Coprime Numbers in Array

[LeetCode](https://leetcode.com/problems/replace-non-coprime-numbers-in-array/)

## 思路

用栈模拟替换过程。对每个新元素 `x`，只要栈非空且 `gcd(栈顶, x) > 1`，
就把两者合并成 `lcm(栈顶, x) = 栈顶 / gcd * x`，弹出栈顶并继续与新的栈顶
比较；直到互质（或栈空）再压入 `x`。最终栈里的内容就是答案。

`gcd` 用欧几里得算法，中间量用 64 位，避免乘法溢出。

## 复杂度

- 时间：O(n log V)，每个元素最多入栈出栈一次
- 空间：O(n)（栈的静态缓冲区）

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
