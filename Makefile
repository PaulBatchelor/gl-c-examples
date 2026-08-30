LIBS = -lGL -lGLU -lglut -lm -lpthread -lcairo

OBJ = lodepng.o

BIN = simple.bin bitmap.bin zoom.bin cairo.bin circle.bin texture.bin \
      cairo_tex.bin gl_circ.bin font.bin grid.bin triangle.bin blend

default: $(BIN) $(OBJ)

blend: blend.c lodepng.o
	$(CC) blend.c lodepng.o -o blend $(LIBS)

example_decode: example_decode.c lodepng.o
	$(CC) $< lodepng.o -o $@

%.o: %.c
	$(CC) -c $< -o $@

%.bin: %.c
	$(CC) $^ -o $@ $(LIBS)

clean:
	rm -rf $(BIN) $(OBJ)
