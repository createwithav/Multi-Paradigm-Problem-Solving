#include <stdio.h>
#include <stdlib.h>

// Function prototypes
double calculate_mean(int *arr, int size);
double calculate_median(int *arr, int size);
int calculate_mode(int *arr, int size);
void sort_array(int *arr, int size);

int main(int argc, char *argv[]) {
    if (argc < 2) {
        printf("Usage: %s <int1> <int2> ...\n", argv[0]);
        return 1;
    }

    int size = argc - 1;
    int *arr = (int *)malloc(size * sizeof(int));
    if (arr == NULL) {
        perror("Memory allocation failed");
        return 1;
    }

    // Parse arguments
    for (int i = 0; i < size; i++) {
        arr[i] = atoi(argv[i + 1]);
    }

    // Calculate Statistics
    double mean = calculate_mean(arr, size);
    
    // For median and mode, we need a sorted array
    sort_array(arr, size);
    
    double median = calculate_median(arr, size);
    int mode = calculate_mode(arr, size);

    printf("Mean: %.2f\n", mean);
    printf("Median: %.2f\n", median);
    printf("Mode: %d\n", mode);

    free(arr);
    return 0;
}

double calculate_mean(int *arr, int size) {
    if (size == 0) return 0.0;
    double sum = 0.0;
    for (int i = 0; i < size; i++) {
        sum += arr[i];
    }
    return sum / size;
}

void sort_array(int *arr, int size) {
    // Insertion sort
    for (int i = 1; i < size; i++) {
        int key = arr[i];
        int j = i - 1;
        while (j >= 0 && arr[j] > key) {
            arr[j + 1] = arr[j];
            j = j - 1;
        }
        arr[j + 1] = key;
    }
}

double calculate_median(int *arr, int size) {
    if (size == 0) return 0.0;
    if (size % 2 == 1) {
        return (double)arr[size / 2];
    } else {
        return (double)(arr[(size / 2) - 1] + arr[size / 2]) / 2.0;
    }
}

int calculate_mode(int *arr, int size) {
    if (size == 0) return 0;
    
    int mode = arr[0];
    int max_count = 1;
    
    int current_count = 1;
    for (int i = 1; i < size; i++) {
        if (arr[i] == arr[i - 1]) {
            current_count++;
        } else {
            if (current_count > max_count) {
                max_count = current_count;
                mode = arr[i - 1];
            }
            current_count = 1;
        }
    }
    
    // Check last run
    if (current_count > max_count) {
        mode = arr[size - 1];
    }
    
    return mode;
}
