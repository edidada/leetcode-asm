# 3307. Find the K-th Character in String Game II（GAS 版）

[LeetCode](https://leetcode.com/problems/find-the-k-th-character-in-string-game-ii/)

## 思路

第 `i` 次操作后字符串长度翻倍为 `2^(i+1)`，后半段正是由该次操作生成的。
从最后一次操作往前倒推：若 `k > 2^i`，说明它来自后半段，令 `k -= 2^i`，
并在 `operations[i] == 1` 时把字符偏移加一。最后返回 `'a' + 偏移`。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(m)，m 为操作数
- 空间：O(1)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
