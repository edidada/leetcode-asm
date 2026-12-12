# 1036. Escape a Large Maze（GAS 版）

[LeetCode](https://leetcode.com/problems/escape-a-large-maze/)

## 思路

网格是 `10^6 · 10^6`，但障碍最多 200 个。若有 200 个障碍围成一个封闭区域，它最多能围住的格子数是 `200·199/2 = 19900`。因此从任一点 BFS，只要可达格子数超过 20000，就一定能突破包围圈到达无穷远。

于是分别从 `source` 和 `target` 做 BFS：

- 到达对面 → 可行；
- 可达格子数超过 20000 → 说明冲出去了，也可行；
- 队列耗尽还没满足上面两条 → 被围死。

坐标按 `r << 20 | c` 打包进 64 位，去重用 65536 槽的开放寻址哈希表，障碍表只有 ≤ 200 项直接线性扫描。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(20000 · 200)（每次 BFS 的访问上限）
- 空间：O(65536)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。