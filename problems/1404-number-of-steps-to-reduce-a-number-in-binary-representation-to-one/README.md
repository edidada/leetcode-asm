# 1404. Number of Steps to Reduce a Number in Binary Representation to One

[LeetCode](https://leetcode.com/problems/number-of-steps-to-reduce-a-number-in-binary-representation-to-one/)

## 思路

不把二进制串转换成整数，而是直接从最低位向最高位模拟。
用 `carry` 保存低位产生的进位：

- 当前位加进位后为偶数，只需除以 2，步数加一；
- 当前位加进位后为奇数，需要先加一（产生新的进位）再除以 2，步数加二。

处理完最高位后，如果仍有进位，说明结果多出了一位，还需要再除一次。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
