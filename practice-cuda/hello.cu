#include <stdio.h>
#include <stdlib.h>
#include <cuda_runtime.h>

#define N 8

#define CHECK(call)                                                  \
    do {                                                             \
        cudaError_t err = (call);                                    \
        if (err != cudaSuccess) {                                    \
            fprintf(stderr, "Error CUDA en %s:%d: %s\n",             \
                    __FILE__, __LINE__, cudaGetErrorString(err));    \
            exit(EXIT_FAILURE);                                      \
        }                                                            \
    } while (0)

// Se ejecuta en la GPU: cada hilo calcula un elemento
__global__ void cuadrados(int *datos, int n) {
    int i = blockIdx.x * blockDim.x + threadIdx.x;
    if (i < n) {
        datos[i] = i * i;
    }
}

int main(void) {
    cudaDeviceProp prop;
    CHECK(cudaGetDeviceProperties(&prop, 0));
    printf("GPU: %s (compute capability %d.%d)\n",
            prop.name, prop.major, prop.minor);

    int host[N];
    int *device = NULL;

    CHECK(cudaMalloc(&device, N * sizeof(int)));

    cuadrados<<<1, N>>>(device, N);
    CHECK(cudaGetLastError());

    CHECK(cudaMemcpy(host, device, N * sizeof(int), cudaMemcpyDeviceToHost));
    CHECK(cudaFree(device));

    for (int i = 0; i < N; i++) {
        printf("%d^2 = %d\n", i, host[i]);
    }
    return 0;
}