# 1847. Closest Room

[LeetCode](https://leetcode.com/problems/closest-room/)

## 思路

离线处理。把房间按面积升序排序，把查询按下限 `minSize` 升序排序。按 `minSize` 从大到小遍历查询，同时把所有面积足够的房间加入一个有序的 id 数组（二分定位后移动元素插入）。对每个查询在有序 id 数组中二分查找 `preferred` 的下界，比较下界元素与它前一个元素，取距离更近者；距离相同时取较小 id。没有满足面积的房间时答案为 -1。

## 复杂度

- 时间：O((n + m) log(n + m) + n·m)（有序数组插入为线性移动）
- 空间：O(n + m)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
