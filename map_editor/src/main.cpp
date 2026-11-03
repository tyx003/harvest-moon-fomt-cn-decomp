#include "cli.hpp"

// Console entry point: everything the editor can do head-less, plus the
// --locate/--selftest/--dump/--png diagnostics used to validate the port.
int main(int argc, char** argv) {
    return hm::runCli(argc, argv);
}
