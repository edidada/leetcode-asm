# 2429. Minimize XOR

[LeetCode](https://leetcode.com/problems/minimize-xor/)

## 思路

结果中 1 的个数必须等于 `num2` 的 popcount。为了让异或值最小，先从高位开始复用 `num1` 中已有的 1；如果还需要更多 1，再从低位开始填充 `num1` 中为 0 的位。

## 复杂度

- 时间：O(log V)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
