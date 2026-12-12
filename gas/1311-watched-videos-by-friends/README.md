# 1311. Get Watched Videos by Your Friends（GAS 版）

[LeetCode](https://leetcode.com/problems/watched-videos-by-friends/)

## 思路

1. 从 `id` 出发在好友图上做 BFS，得到每个人到 `id` 的最短距离。
2. 取出所有距离恰好为 `level` 的人，把他们看过的视频汇总计数（同名字符串线性查重）。
3. 按「观看次数升序，次数相同按视频名字典序升序」排序后返回。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n + m + k^2)（`k` 为去重后的视频数）
- 空间：O(n + k)
## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
