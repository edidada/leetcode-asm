# 3069. Distribute Elements Into Two Arrays I（GAS 版）

[LeetCode](https://leetcode.com/problems/distribute-elements-into-two-arrays-i/)

## 思路

`arr1` 和 `arr2` 分别以 `nums[0]`、`nums[1]` 初始化。之后依次处理每个元素：若 `arr1` 末尾大于 `arr2` 末尾就追加到 `arr1`，否则追加到 `arr2`。最后把两个数组按顺序拼接，写入静态结果缓冲区。

## GAS 要点

- 辅助数据放在 .bss 静态缓冲里，避免大数组占栈。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(n)

