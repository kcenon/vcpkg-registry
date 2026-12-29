#include <cstdlib>
#include <iostream>

// Verify installation, headers, and symbol linking against logger_system.
#include <kcenon/logger/builders/writer_builder.h>
#include <kcenon/logger/forward.h>

int main()
{
    auto writer = kcenon::logger::writer_builder().console().build();
    if (!writer) {
        return EXIT_FAILURE;
    }
    std::cout << "logger_system e2e: OK" << std::endl;
    return EXIT_SUCCESS;
}
