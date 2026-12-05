# 3028. Ant on the Boundary

[LeetCode](https://leetcode.com/problems/ant-on-the-boundary/)

## 思路

从位置 0 出发，依次累加移动距离。若某次移动后位置重新变为 0，说明蚂蚁回到了边界，计数加一。遍历结束返回计数。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
