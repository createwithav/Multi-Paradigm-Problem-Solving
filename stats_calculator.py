import sys

class StatisticsCalculator:
    def __init__(self, data):
        self.data = data

    def calculate_mean(self):
        if not self.data:
            return 0.0
        return sum(self.data) / len(self.data)

    def calculate_median(self):
        if not self.data:
            return 0.0
        sorted_data = sorted(self.data)
        n = len(sorted_data)
        if n % 2 == 1:
            return float(sorted_data[n // 2])
        else:
            return (sorted_data[n // 2 - 1] + sorted_data[n // 2]) / 2.0

    def calculate_mode(self):
        if not self.data:
            return None
        
        counts = {}
        for num in self.data:
            counts[num] = counts.get(num, 0) + 1
            
        max_count = 0
        mode = self.data[0] # Default to first element if all counts are 1
        
        # To align with C/OCaml implementation which might pick the first or smallest mode
        # Let's iterate through unique sorted keys for deterministic behavior if multiple modes
        for num in sorted(counts.keys()):
            if counts[num] > max_count:
                max_count = counts[num]
                mode = num
                
        return mode

if __name__ == "__main__":
    if len(sys.argv) < 2:
        print(f"Usage: {sys.argv[0]} <int1> <int2> ...")
        sys.exit(1)

    try:
        data = [int(arg) for arg in sys.argv[1:]]
    except ValueError:
        print("Error: All arguments must be integers.")
        sys.exit(1)

    stats = StatisticsCalculator(data)
    
    mean = stats.calculate_mean()
    median = stats.calculate_median()
    mode = stats.calculate_mode()

    print(f"Mean: {mean:.2f}")
    print(f"Median: {median:.2f}")
    print(f"Mode: {mode}")
