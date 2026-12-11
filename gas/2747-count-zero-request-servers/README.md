# LeetCode 2747. Count Zero Request Servers（GAS 版）

[LeetCode](https://leetcode.com/problems/count-zero-request-servers/)

## 思路

离线处理查询：把日志按时间排序，把查询按查询值排序并保留原始下标。按查询值从小到大移动滑动窗口 `[q - x, q]`，用计数数组维护窗口内每个服务器的请求数，同时记录活跃服务器（请求数大于 0）的数量。每个查询的答案就是 `n - 活跃服务器数`。

## GAS 要点

- 辅助数据放在 .bss 静态缓冲里，避免大数组占栈。
- 公共逻辑抽成 .L 局部子程序，用 call 复用。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O((logsSize + queriesSize) log(logsSize + queriesSize))
- 空间：O(n + logsSize + queriesSize)

