# 775. Global and Local Inversions

[LeetCode](https://leetcode.com/problems/global-and-local-inversions/)

## 思路

任何局部逆序也是全局逆序，所以只需判断能否出现"距离 ≥ 2 的逆序"。对排列而言，这等价于每个元素离自己的最终位置不超过 1：扫一遍检查 `|nums[i] - i| <= 1`。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。