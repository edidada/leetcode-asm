# 1629. Slowest Key

[LeetCode](https://leetcode.com/problems/slowest-key/)

## 思路

按下标顺序计算每次按键的持续时间 `releaseTimes[i] - releaseTimes[i-1]`，维护最大持续时间及对应的键。若持续时间相同，则选择 ASCII 值更大的键。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
