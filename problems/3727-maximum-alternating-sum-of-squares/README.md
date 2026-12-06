# 3727. Maximum Alternating Sum of Squares

[LeetCode](https://leetcode.com/problems/maximum-alternating-sum-of-squares/)

## 思路

按平方值升序后，最大的 ceil(n/2) 个放在正号位、最小的 floor(n/2) 个放在负号位即可取到最大值。

## 复杂度

- 时间：O(n + A)
- 空间：O(A)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
