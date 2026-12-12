# 3227. Vowels Game in a String（GAS 版）

[LeetCode](https://leetcode.com/problems/vowels-game-in-a-string/)

## 思路

Alice 先手，只要字符串中存在至少一个元音，她就可以取走一段包含该元音的子串，此后 Bob 无法行动。因此答案等价于：字符串是否含有元音。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
