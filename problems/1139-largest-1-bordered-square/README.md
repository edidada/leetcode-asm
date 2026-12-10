# 1139. Largest 1-Bordered Square

[LeetCode](https://leetcode.com/problems/largest-1-bordered-square/)

## 思路

先做二维前缀和，任意矩形内 `1` 的个数 O(1) 求出。

然后从最大可能边长 `s = n` 往小枚举，对每个左上角 `(i, j)` 检查四条边：

- 上边 `(i, j) - (i, j+s)`
- 下边 `(i+s-1, j) - (i+s-1, j+s)`
- 左边 `(i, j) - (i+s, j)`
- 右边 `(i, j+s-1) - (i+s, j+s)`

四条边的 1 的个数都等于 `s` 就说明边框全 1，返回 `s²`。全都试完仍没有则返回 0。

## 复杂度

- 时间：O(n³)
- 空间：O(n²)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。