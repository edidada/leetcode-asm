# 202. Happy Number

[LeetCode](https://leetcode.com/problems/happy-number/)

## 思路

把数位平方和看成链，用快慢指针判环；环入口为 1 即快乐数。

## 复杂度

- 时间：O(log n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
