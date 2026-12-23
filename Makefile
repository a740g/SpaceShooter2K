# Space Shooter 2000 build
ifeq ($(OS),Windows_NT)
    EXE := .exe
else
    EXE :=
endif

ifneq ($(strip $(QB64PE_PATH)),)
    QB64PE ?= $(QB64PE_PATH)/qb64pe$(EXE)
else ifneq ($(wildcard ../QB64pe/qb64pe$(EXE)),)
    QB64PE ?= ../QB64pe/qb64pe$(EXE)
else ifneq ($(wildcard ../qb64pe/qb64pe$(EXE)),)
    QB64PE ?= ../qb64pe/qb64pe$(EXE)
else
    QB64PE ?= qb64pe$(EXE)
endif

QB64FLAGS ?= -x -w -e -m -f:OptimizeCppProgram=true
TEST_QB64FLAGS ?= -x -w -e -m
TARGET := SpaceShooter2k$(EXE)
SOURCE := SpaceShooter2k.bas
INCLUDES := $(wildcard source/*.bi source/*.bm)
ICON := SpaceShooter2k.ico
TEST_TARGET := test_main$(EXE)
TEST_SOURCE := tests/test_main.bas
TEST_INCLUDES := $(wildcard tests/*.bi tests/*.bm)

.PHONY: all run test clean
all: $(TARGET)

$(TARGET): $(SOURCE) $(INCLUDES) $(ICON) Makefile
	"$(QB64PE)" $(QB64FLAGS) "$(abspath $(SOURCE))" -o "$(abspath $(TARGET))"

run: $(TARGET)
	"$(abspath $(TARGET))"

test: $(TEST_TARGET)
	"$(abspath $(TEST_TARGET))" $(ARGS)

$(TEST_TARGET): $(TEST_SOURCE) $(TEST_INCLUDES) $(INCLUDES) Makefile
	"$(QB64PE)" $(TEST_QB64FLAGS) "$(abspath $(TEST_SOURCE))" -o "$(abspath $(TEST_TARGET))"

clean:
ifeq ($(OS),Windows_NT)
	@if exist "$(TARGET)" del /q "$(TARGET)"
	@if exist "$(TEST_TARGET)" del /q "$(TEST_TARGET)"
else
	rm -f "$(TARGET)" "$(TEST_TARGET)"
endif
