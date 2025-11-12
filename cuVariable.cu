//
// Created by PravinMore on 12/11/2025.
//

#include "cuVariable.cuh"

#include <iostream>
using namespace std;

// GPU kernel function
__global__ void displayVariables(int age, double height, char grade, bool isStudent) {
    // Each GPU thread will execute this
    printf("Age: %d\n", age);
    printf("Height: %.1f\n", height);
    printf("Grade: %c\n", grade);
    printf("Is student: %d\n", isStudent); // 1 = true, 0 = false
}

int main() {
    // CPU variables
    int age = 25;
    double height = 5.9;
    char grade = 'A';
    bool isStudent = true;

    cout << "=== Running on CPU ===" << endl;
    cout << "Age: " << age << endl;
    cout << "Height: " << height << endl;
    cout << "Grade: " << grade << endl;
    cout << "Is student: " << isStudent << endl;

    cout << "\n=== Running on GPU ===" << endl;
    // Launch GPU kernel with 1 thread
    displayVariables<<<1, 1>>>(age, height, grade, isStudent);

    // Wait for GPU to finish before program exits
    cudaDeviceSynchronize();

    return 0;
}
