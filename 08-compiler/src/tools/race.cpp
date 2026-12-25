#include <cstdio>
#include <thread>

volatile bool flag = false;
volatile bool stop = false;

int main() {
    std::thread producer([] { flag = true; });
    std::thread consumer([] {
        while (!flag) {}
        stop = true;
    });
    producer.join();
    consumer.join();
    std::printf("stop=%d\n", (int)stop);
    return 0;
}
