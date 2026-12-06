# 1706. Where Will the Ball Fall

[LeetCode](https://leetcode.com/problems/where-will-the-ball-fall/)

## 思路

对每一列的小球逐行模拟。若当前格子是 `1`，小球要向右移动，要求右侧格子
也存在且也是 `1`；若当前格子是 `-1`，小球要向左移动，要求左侧格子也存在
且也是 `-1`。任一条件不满足则小球卡住，结果为 -1。成功走完所有行则记录
最终列号。

## 复杂度

- 时间：O(rows * cols)
- 空间：O(cols)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
