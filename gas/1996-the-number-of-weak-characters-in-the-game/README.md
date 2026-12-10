# 1996. The Number of Weak Characters in the Game（GAS 版）

[LeetCode](https://leetcode.com/problems/the-number-of-weak-characters-in-the-game/)

## 思路

把攻击与防御编码成 64 位键（攻击降序、防御升序），排序后从强到弱扫描并维护最大防御。

## GAS 要点

- 键为 (attack<<32)|(100000-defense)，排序后逆序扫描；防御小于历史最大值即为弱角色。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n log n)
- 空间：O(n)
