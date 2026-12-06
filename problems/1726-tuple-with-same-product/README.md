# 1726. Tuple with Same Product

[LeetCode](https://leetcode.com/problems/tuple-with-same-product/)

## 思路

枚举所有下标对 `(i, j)`，计算乘积 `nums[i] * nums[j]` 并保存。将所有乘积排序后，统计每个乘积出现的次数 `k`。

对同一个乘积，任取两个不同的下标对，可以组成 `8` 个有序四元组（两个下标对内部各可交换，且两个下标对之间也可交换）。因此该乘积贡献：

```
8 * C(k, 2) = 4 * k * (k - 1)
```

把所有乘积的贡献相加即可。

## 复杂度

- 时间：O(n² log n)
- 空间：O(n²)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
