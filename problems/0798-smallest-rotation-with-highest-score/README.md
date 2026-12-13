# 798. Smallest Rotation with Highest Score

元素 j 的值为 v 时，它只在两段旋转编号区间内满足 `A[i] <= i`。用差分数组把这两段区间加成，前缀和得到每个 K 的得分，取第一个最大值。

- 时间 O(n)，空间 O(n)。