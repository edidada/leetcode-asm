# 553. Optimal Division

[LeetCode](https://leetcode.com/problems/optimal-division/)

## 思路

`a1/a2/a3/...` 中除第一个数外都做分母才能让结果最大，所以输出 `a1/(a2/a3/...)`；只有一个数或两个数时不需要括号。

## 复杂度

- 时间：O(n)
- 空间：O(n)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。