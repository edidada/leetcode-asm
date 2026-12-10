# 2150. Find All Lonely Numbers in the Array（GAS 版）

[LeetCode](https://leetcode.com/problems/find-all-lonely-numbers-in-the-array/)

## 思路

用计数数组统计每个值出现的次数。一个数 `x` 是孤独数当且仅当：

- `count[x] == 1`
- `count[x - 1] == 0`（`x == 0` 时忽略）
- `count[x + 1] == 0`

按值从小到大扫描计数数组，把满足条件的数依次放入结果。

## GAS 要点

- 辅助数据放在 .bss 静态缓冲里，避免大数组占栈。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n + V)，`V = 100000`
- 空间：O(V)

