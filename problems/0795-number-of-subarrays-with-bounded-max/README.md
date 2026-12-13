# 795. Number of Subarrays with Bounded Max

答案 = 「所有元素都 <= right 的子数组数」−「所有元素都 <= left−1 的子数组数」，每一部分用一遍线性扫描：遇到越界值就清零当前连续长度。

- 时间 O(n)，空间 O(1)。