# 1779. Find Nearest Point That Has the Same X or Y Coordinate

[LeetCode](https://leetcode.com/problems/find-nearest-point-that-has-the-same-x-or-y-coordinate/)

## 思路

遍历所有点，跳过 x 和 y 都与目标点不同的点。对有效点计算曼哈顿距离
`|px - x| + |py - y|`，记录最小距离及其下标。只有距离严格更小时才更新，
因此距离相同时自然保留下标最小的点。没有有效点时返回 `-1`。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
