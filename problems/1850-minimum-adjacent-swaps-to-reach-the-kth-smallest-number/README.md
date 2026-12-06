# 1850. Minimum Adjacent Swaps to Reach the K-th Smallest Number

[LeetCode](https://leetcode.com/problems/minimum-adjacent-swaps-to-reach-the-kth-smallest-number/)

## 思路

对原数字串连续执行 `k` 次“下一个排列”，得到第 `k` 小的目标串。然后把目标串逐步调整为原串：从左到右，对原串的第 `i` 个字符，在目标串中从位置 `i` 开始找到相同的字符，并把它一路冒泡交换到位置 `i`，累计交换次数。由贪心性质，这样得到的就是最少相邻交换数。

## 复杂度

- 时间：O(k·n + n²)
- 空间：O(n)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
