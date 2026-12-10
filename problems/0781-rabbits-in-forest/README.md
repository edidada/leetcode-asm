# 781. Rabbits in Forest

[LeetCode](https://leetcode.com/problems/rabbits-in-forest/)

## 思路

报同一个数 `r` 的兔子，最多 `r+1` 只可以同色。统计每个答案出现次数 `c`，该颜色组数 `ceil(c/(r+1))`，总数累加 `组数×(r+1)`。

## 复杂度

- 时间：O(n + 1000)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动
