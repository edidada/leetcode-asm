# 598. Range Addition II

[LeetCode](https://leetcode.com/problems/range-addition-ii/)

## 思路

所有操作的交集是 [0, minA) x [0, minB)，答案就是 minA * minB。

## 复杂度

- 时间：O(k)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
