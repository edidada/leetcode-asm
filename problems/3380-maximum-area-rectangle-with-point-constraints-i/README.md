# 3380. Maximum Area Rectangle With Point Constraints I

[LeetCode](https://leetcode.com/problems/maximum-area-rectangle-with-point-constraints-i/)

## 思路

枚举两个点作为矩形的对角顶点（要求 x、y 都不相同），由此确定矩形的
`[x1, x2] × [y1, y2]`。再扫描全部点：

- 统计落在闭矩形内的点数，必须恰好为 4；
- 检查四个角是否都出现在点集中。

满足条件时用 `(x2 - x1) * (y2 - y1)` 更新最大面积，否则跳过。双重循环
枚举顶点、内层扫描所有点，复杂度 O(n³)。

## 复杂度

- 时间：O(n³)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
