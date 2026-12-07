# 2410. Maximum Matching of Players With Trainers

[LeetCode](https://leetcode.com/problems/maximum-matching-of-players-with-trainers/)

## 思路

将玩家能力和教练能力分别升序排序，然后用双指针贪心匹配：若当前教练能带当前玩家就配对并同时后移，否则换下一个更强的教练。

## 复杂度

- 时间：O(n log n + m log m)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
