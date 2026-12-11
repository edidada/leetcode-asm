# 2657. Find the Prefix Common Array of Two Arrays（GAS 版）

[LeetCode](https://leetcode.com/problems/find-the-prefix-common-array-of-two-arrays/)

## 思路

维护 `A`、`B` 各自的已见标记和公共元素计数 `common`。处理第 `i` 个位置：

- 若 `A[i] == B[i]`，`common` 加一；
- 否则分别检查 `A[i]` 是否已在 `B` 中出现、`B[i]` 是否已在 `A` 中出现，是则加分，然后标记。

`result[i] = common`。

## GAS 要点

- 辅助数据放在 .bss 静态缓冲里，避免大数组占栈。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(n)

