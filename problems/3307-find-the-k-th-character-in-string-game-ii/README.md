# 3307. Find the K-th Character in String Game II

[LeetCode](https://leetcode.com/problems/find-the-k-th-character-in-string-game-ii/)

## 思路

第 `i` 次操作后字符串长度翻倍为 `2^(i+1)`，后半段正是由该次操作生成的。
从最后一次操作往前倒推：若 `k > 2^i`，说明它来自后半段，令 `k -= 2^i`，
并在 `operations[i] == 1` 时把字符偏移加一。最后返回 `'a' + 偏移`。

## 复杂度

- 时间：O(m)，m 为操作数
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
