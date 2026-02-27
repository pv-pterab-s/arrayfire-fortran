AF_PATH?=/opt/arrayfire
AF_LIB_NAME?=af
AF_FORT=af_fortran
FC:=gfortran
CXX:=g++

LIB:=lib
AF_CFLAGS  = -I$(AF_PATH)/include

AF_FORT_LIB_PATH = $(AF_FORT_PATH)/$(LIB)/
AF_LIB_PATH      = $(AF_PATH)/$(LIB)/

UNAME_S := $(shell uname -s)
ifeq ($(UNAME_S),Darwin)
SHARED_EXT := dylib
SHARED_LDFLAGS := -dynamiclib
else
SHARED_EXT := so
SHARED_LDFLAGS := -shared
endif

AF_FORT_LIB=$(AF_FORT_LIB_PATH)/lib$(AF_FORT).$(SHARED_EXT)
AF_FORT_FILE=$(AF_FORT_LIB_PATH)/arrayfire.f90
