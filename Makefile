# Space Shooter 2000 build (QB64-PE 4.8.1+)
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
TARGET := SpaceShooter2k$(EXE)
SOURCE := SpaceShooter2k.bas
INCLUDES := $(wildcard source/*.bi source/*.bm)
ICON := SpaceShooter2k.ico

# The installed compiler uses a shared internal build area.
.PHONY: all run clean
all: $(TARGET)

$(TARGET): $(SOURCE) $(INCLUDES) $(ICON) Makefile
	"$(QB64PE)" $(QB64FLAGS) "$(abspath $(SOURCE))" -o "$(abspath $(TARGET))"

run: $(TARGET)
	"$(abspath $(TARGET))"

clean:
ifeq ($(OS),Windows_NT)
	@if exist "$(TARGET)" del /q "$(TARGET)"
else
	rm -f "$(TARGET)"
endif
