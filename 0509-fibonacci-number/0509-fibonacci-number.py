class Solution(object):
    def fib(self, n):
        """
        :type n: int
        :rtype: int
        """
        first=0
        second=1
        for a in range(n):
            next=first+second
            first=second
            second=next

        return first