# 2280. Minimum Lines to Represent a Line Chart

[LeetCode](https://leetcode.com/problems/minimum-lines-to-represent-a-line-chart/)

## 思路

股票价格已按天数升序给出。相邻两个点确定一条线段的斜率；当斜率发生变化时，就需要开始一条新的线。

用交叉相乘比较斜率，避免浮点数：

```text
(p[i-1] - p[i-2]) * (d[i] - d[i-1])
  == (p[i] - p[i-1]) * (d[i-1] - d[i-2])
```

乘法使用 64 位，防止坐标差相乘时溢出。点数少于 2 时返回 0。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
