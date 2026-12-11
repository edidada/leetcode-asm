# 2280. Minimum Lines to Represent a Line Chart（GAS 版）

[LeetCode](https://leetcode.com/problems/minimum-lines-to-represent-a-line-chart/)

## 思路

股票价格已按天数升序给出。相邻两个点确定一条线段的斜率；当斜率发生变化时，就需要开始一条新的线。

用交叉相乘比较斜率，避免浮点数：

```text
(p[i-1] - p[i-2]) * (d[i] - d[i-1])
  == (p[i] - p[i-1]) * (d[i-1] - d[i-2])
```

乘法使用 64 位，防止坐标差相乘时溢出。点数少于 2 时返回 0。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)

