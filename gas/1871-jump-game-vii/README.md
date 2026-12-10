# 1871. Jump Game VII（GAS 版）

[LeetCode](https://leetcode.com/problems/jump-game-vii/)

## 思路

滑动窗口维护可达位置计数：加入 i-minJump、移除 i-maxJump-1，当前位为 0 且计数为正时可达。

## GAS 要点

- 可达标记用字节数组；答案即末位是否可达。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(n)
