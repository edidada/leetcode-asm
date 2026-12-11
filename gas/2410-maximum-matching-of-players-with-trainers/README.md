# 2410. Maximum Matching of Players With Trainers（GAS 版）

[LeetCode](https://leetcode.com/problems/maximum-matching-of-players-with-trainers/)

## 思路

将玩家能力和教练能力分别升序排序，然后用双指针贪心匹配：若当前教练能带当前玩家就配对并同时后移，否则换下一个更强的教练。

## GAS 要点

- 公共逻辑抽成 .L 局部子程序，用 call 复用。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n log n + m log m)
- 空间：O(1)

