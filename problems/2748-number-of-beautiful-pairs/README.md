# 2748. Number of Beautiful Pairs

[LeetCode](https://leetcode.com/problems/number-of-beautiful-pairs/)

## 思路

对所有 `i < j`，求出 `nums[i]` 的首位数字（反复除以 10 直到小于 10）和 `nums[j]` 的末位数字（对 10 取余），用辗转相除法判断最大公约数是否为 1。

## 复杂度

- 时间：O(n² log V)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
