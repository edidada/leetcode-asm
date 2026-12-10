# 825. Friends Of Appropriate Ages

[LeetCode](https://leetcode.com/problems/friends-of-appropriate-ages/)

## 思路

年龄只有 1..120，先做频次。对每个年龄 `a`，能发请求的目标年龄 `b` 满足 `b > a/2 + 7` 且 `b <= a`，用前缀和一次得到区间人数，再减掉自己。

## 复杂度

- 时间：O(n + 120)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
