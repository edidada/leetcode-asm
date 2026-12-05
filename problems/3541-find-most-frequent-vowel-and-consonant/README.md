# 3541. Find Most Frequent Vowel and Consonant

[LeetCode](https://leetcode.com/problems/find-most-frequent-vowel-and-consonant/)

## 思路

统计 26 个字母各自的出现次数，然后分别找出元音（a、e、i、o、u）和辅音中的最大频率，二者相加即为答案。

## 复杂度

- 时间：O(n + 26)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
