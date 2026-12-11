# 2381. Shifting Letters II（GAS 版）

[LeetCode](https://leetcode.com/problems/shifting-letters-ii/)

## 思路

每个操作都是对区间 `[l, r]` 中所有字符做一次 +1 或 -1，适合用差分数组。

对操作 `[l, r, direction]`：

- `diff[l] += delta`
- `diff[r + 1] -= delta`

其中前进为 `+1`，回退为 `-1`。处理完所有操作后求前缀和，得到每个位置的累计位移。把位移对 26 取模（先加一个足够大的 26 的倍数避免负数），再作用到原字符上即可。

## GAS 要点

- 辅助数据放在 .bss 静态缓冲里，避免大数组占栈。
- 32 位除法用 divl，每次除法前把 edx 清零。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n + m)
- 空间：O(n)

