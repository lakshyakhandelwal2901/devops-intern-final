#!/bin/bash
# Complete workflow test script
# Tests all components of the DevOps pipeline

echo "========================================"
echo "DevOps Workflow Complete Test Suite"
echo "========================================"
echo ""

# Color codes for output
GREEN='\033[0;32m'
RED='\033[0;31m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# Test counter
PASSED=0
FAILED=0

# Function to print test results
print_result() {
    if [ $1 -eq 0 ]; then
        echo -e "${GREEN}✓ PASSED${NC}: $2"
        ((PASSED++))
    else
        echo -e "${RED}✗ FAILED${NC}: $2"
        ((FAILED++))
    fi
    echo ""
}

# Test 1: hello.py
echo -e "${YELLOW}Test 1: Running hello.py...${NC}"
OUTPUT=$(python hello.py 2>&1)
if [[ "$OUTPUT" == *"Hello, DevOps!"* ]]; then
    print_result 0 "hello.py script works correctly"
else
    print_result 1 "hello.py script failed"
fi

# Test 2: sysinfo.sh
echo -e "${YELLOW}Test 2: Running sysinfo.sh...${NC}"
OUTPUT=$(./scripts/sysinfo.sh 2>&1)
if [[ "$OUTPUT" == *"System Information"* ]] && [[ "$OUTPUT" == *"Current User"* ]]; then
    print_result 0 "sysinfo.sh script works correctly"
else
    print_result 1 "sysinfo.sh script failed"
fi

# Test 3: Dockerfile exists
echo -e "${YELLOW}Test 3: Checking Dockerfile...${NC}"
if [ -f "Dockerfile" ]; then
    print_result 0 "Dockerfile exists"
else
    print_result 1 "Dockerfile not found"
fi

# Test 4: Docker build
echo -e "${YELLOW}Test 4: Building Docker image...${NC}"
docker build -t devops-hello . > /dev/null 2>&1
if [ $? -eq 0 ]; then
    print_result 0 "Docker image built successfully"
else
    print_result 1 "Docker build failed"
fi

# Test 5: Docker run
echo -e "${YELLOW}Test 5: Running Docker container...${NC}"
OUTPUT=$(docker run --rm devops-hello 2>&1)
if [[ "$OUTPUT" == *"Hello, DevOps!"* ]]; then
    print_result 0 "Docker container runs correctly"
else
    print_result 1 "Docker container failed"
fi

# Test 6: GitHub Actions workflow
echo -e "${YELLOW}Test 6: Checking GitHub Actions workflow...${NC}"
if [ -f ".github/workflows/ci.yml" ]; then
    print_result 0 "GitHub Actions workflow file exists"
else
    print_result 1 "GitHub Actions workflow file not found"
fi

# Test 7: Nomad job file
echo -e "${YELLOW}Test 7: Checking Nomad job file...${NC}"
if [ -f "nomad/hello.nomad" ]; then
    print_result 0 "Nomad job file exists"
else
    print_result 1 "Nomad job file not found"
fi

# Test 8: Loki setup documentation
echo -e "${YELLOW}Test 8: Checking Loki setup documentation...${NC}"
if [ -f "monitoring/loki_setup.txt" ]; then
    print_result 0 "Loki setup documentation exists"
else
    print_result 1 "Loki setup documentation not found"
fi

# Test 9: README.md
echo -e "${YELLOW}Test 9: Checking README.md...${NC}"
if [ -f "README.md" ] && grep -q "DevOps Intern Final Assessment" README.md; then
    print_result 0 "README.md is properly formatted"
else
    print_result 1 "README.md validation failed"
fi

# Summary
echo "========================================"
echo "Test Summary"
echo "========================================"
echo -e "Tests Passed: ${GREEN}$PASSED${NC}"
echo -e "Tests Failed: ${RED}$FAILED${NC}"
echo "Total Tests: $((PASSED + FAILED))"
echo ""

if [ $FAILED -eq 0 ]; then
    echo -e "${GREEN}🎉 All tests passed! Project is ready for submission.${NC}"
    exit 0
else
    echo -e "${RED}⚠️  Some tests failed. Please review and fix.${NC}"
    exit 1
fi
