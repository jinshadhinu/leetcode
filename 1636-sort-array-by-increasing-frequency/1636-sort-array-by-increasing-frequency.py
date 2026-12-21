class Solution(object):
    def frequencySort(self, nums):
        """
        :type nums: List[int]
        :rtype: List[int]
        """
        r=Counter(nums)
        nums.sort(key=lambda x:(r[x],-x))
        return nums