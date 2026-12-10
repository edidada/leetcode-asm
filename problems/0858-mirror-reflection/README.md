# 858. Mirror Reflection

[LeetCode](https://leetcode.com/problems/mirror-reflection/)

## 思路

把 `p, q` 用最大公约数约分：约分后 `p` 为偶数时落在 2 号接收器；`p` 为奇数且 `q` 为奇数时落在 1 号；`p` 为奇数且 `q` 为偶数时落在 0 号。

## 复杂度

- 时间：O(log p)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
