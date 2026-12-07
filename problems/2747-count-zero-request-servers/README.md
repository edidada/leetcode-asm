# LeetCode 2747. Count Zero Request Servers

[LeetCode](https://leetcode.com/problems/count-zero-request-servers/)

## 思路

离线处理查询：把日志按时间排序，把查询按查询值排序并保留原始下标。按查询值从小到大移动滑动窗口 `[q - x, q]`，用计数数组维护窗口内每个服务器的请求数，同时记录活跃服务器（请求数大于 0）的数量。每个查询的答案就是 `n - 活跃服务器数`。

## 复杂度

- 时间：O((logsSize + queriesSize) log(logsSize + queriesSize))
- 空间：O(n + logsSize + queriesSize)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
