# 825. Friends Of Appropriate Ages（GAS 版）

[LeetCode](https://leetcode.com/problems/friends-of-appropriate-ages/)

## 思路

年龄只有 1..120，先做频次。对每个年龄 `a`，能发请求的目标年龄 `b` 满足 `b > a/2 + 7` 且 `b <= a`，用前缀和一次得到区间人数，再减掉自己。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n + 120)
- 空间：O(1)

