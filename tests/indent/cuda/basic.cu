__global__ void add(int *a, int n) {
  int i = threadIdx.x;
  if (i < n) {
    a[i] += 1;
  } else {
    a[i] = 0;
  }
}

int main() {
  add<<<1, 256>>>(nullptr, 3);
  return 0;
}
