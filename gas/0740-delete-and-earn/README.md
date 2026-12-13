# 740. Delete and Earn

[LeetCode](https://leetcode.com/problems/delete-and-earn/)

## 思路

先按值统计出现次数，`v` 的权重是 `cnt[v] * v`；因为删掉 `v` 会连带删掉 `v-1` 与 `v+1`，问题等价于在值域上做「不能取相邻位置」的加权打家劫舍，两个滚动变量即可。

## 复杂度

- 时间 O(n + maxVal)，空间 O(maxVal)

## 文件

- `solution.asm` / `solution.s`：NASM / GAS 实现
- `test.c`：C 测试驱动（固定用例）

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
