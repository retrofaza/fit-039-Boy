ARCH = 
#win32
#osx-x86
#osx-ppc

# Generic settings for Unix-like platforms
CC = x86_64-aros-gcc
RANLIB = ranlib
AR = ar
MAKE = make
TARGET = boy

CFLAGS = -Wall -O2 -march=x86-64 -ffast-math
LDFLAGS = -lSDL -lGL -lm
OBJ = main.o gl_render.o wavefront.o tga.o cgm.o cgm_gl.o writer.o \
catmull-rom.o stripe.o stiks.o houses.o vecmat.o 


# Sound with mpglib
OBJ += mp3.o mpglib/libmpg.a

# Sound with fmod (Needed only for Windoze because mpglib fails)
#OBJ += mp3fmod.o
#LDFLAGS += -lfmod

export

$(TARGET): $(OBJ)
	$(CC) -o $(TARGET) $(OBJ) $(LDFLAGS)
	# strip $(TARGET)

mpglib/libmpg.a:
	cd mpglib && $(MAKE)

clean:
	-(cd mpglib && $(MAKE) clean)
	rm *.o $(TARGET) *~
